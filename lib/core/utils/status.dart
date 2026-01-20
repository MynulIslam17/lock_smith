enum jobStatus { reqPending, inProgress, completed, incompleted, rejected }


String getJobStatus(jobStatus status){

  switch(status){

    case  jobStatus.reqPending : return "Req Pending";
    case jobStatus.inProgress : return "In Progress";
    case jobStatus.completed : return "Completed";
    case jobStatus.incompleted : return "Incompleted";
    case jobStatus.rejected : return "Rejected";

  }

}
