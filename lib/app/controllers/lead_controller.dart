import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/lead_model.dart';

class LeadController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  var leads = <LeadModel>[].obs;
  var filteredLeads = <LeadModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchLeads();
  }

  void fetchLeads() {
    _firestore
        .collection('leads')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .listen((snapshot) {
      leads.value = snapshot.docs
          .map((doc) => LeadModel.fromMap(doc.id, doc.data()))
          .toList();
      filteredLeads.value = List.from(leads);
    });
  }

  Future<void> addLead(LeadModel lead) async {
    await _firestore.collection('leads').add(lead.toMap());
  }

  Future<void> deleteLead(String id) async {
    await _firestore.collection('leads').doc(id).delete();
  }

  void searchLeads(String query) {
    if (query.isEmpty) {
      filteredLeads.value = List.from(leads);
    } else {
      final lowerQuery = query.toLowerCase();
      filteredLeads.value = leads.where((lead) {
        return lead.name.toLowerCase().contains(lowerQuery) ||
            lead.phone.toLowerCase().contains(lowerQuery) ||
            lead.course.toLowerCase().contains(lowerQuery) ||
            lead.location.toLowerCase().contains(lowerQuery) ||
            lead.qualification.toLowerCase().contains(lowerQuery) ||
            lead.yearOfPassing.toLowerCase().contains(lowerQuery) ||
            lead.source.toLowerCase().contains(lowerQuery) ||
            lead.followUp.toLowerCase().contains(lowerQuery) ||
            lead.assignedTo.toLowerCase().contains(lowerQuery);
      }).toList();
    }
  }

  void filterLeadsByDate(DateTime? start, DateTime? end) {
    if (start == null && end == null) {
      filteredLeads.value = List.from(leads);
      return;
    }

    filteredLeads.value = leads.where((lead) {
      final created = lead.createdAt;
      if (start != null && end != null) {
        return !created.isBefore(start) && !created.isAfter(end);
      } else if (start != null) {
        return !created.isBefore(start);
      } else if (end != null) {
        return !created.isAfter(end);
      }
      return true;
    }).toList();
  }

  // New method to update reschedule date
  Future<void> updateRescheduleDate(String leadId, DateTime newDate) async {
    await _firestore.collection('leads').doc(leadId).update({
      'rescheduleDate': newDate,
    });
  }

  List<LeadModel> get rescheduledLeads {
    return leads.where((lead) => lead.rescheduleDate != null).toList()
      ..sort((a, b) => a.rescheduleDate!.compareTo(b.rescheduleDate!));
  }


}
