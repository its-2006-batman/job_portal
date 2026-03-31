package org.practice.harshit.repo;

import org.practice.harshit.model.JobPost;
import org.springframework.stereotype.Repository;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

@Repository
public class jobRepo {

    List<JobPost> jobs= new ArrayList<>(Arrays.asList(
            new JobPost(1, "Software Engineer", "Develop and maintain software applications.", 2, Arrays.asList("Java", "Spring Boot", "SQL")),
            new JobPost(2, "Frontend Developer", "Design and implement user interfaces.", 3, Arrays.asList("JavaScript", "React", "CSS")),
            new JobPost(3, "Data Scientist", "Analyze and interpret complex data.", 4, Arrays.asList("Python", "Machine Learning", "Data Visualization")),
            new JobPost(4, "DevOps Engineer", "Manage and automate infrastructure.", 5, Arrays.asList("Docker", "Kubernetes", "AWS"))
    ));

    public List<JobPost> getAllJobs(){
        return jobs;
    }

    public void addJobs(JobPost job){
        jobs.add(job);
        System.out.println(jobs);
    }
}
