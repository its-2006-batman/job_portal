package org.practice.harshit.service;

import org.practice.harshit.model.JobPost;
import org.practice.harshit.repo.jobRepo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class jobService {

    @Autowired
    private jobRepo repository;

    public void addJobs(JobPost job){
        repository.addJobs(job);
    }

    public List<JobPost> getAllJobs(){
        return repository.getAllJobs();
    }
}
