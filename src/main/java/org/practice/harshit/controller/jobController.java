package org.practice.harshit.controller;

import org.practice.harshit.model.JobPost;
import org.practice.harshit.service.jobService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import java.util.List;

@Controller
public class jobController {

    @Autowired
    private jobService service;
    @Autowired
    private JobPost jobPost;

    @GetMapping({"/" , "/home"})
    public String home(){
        return "home";
    }

    @GetMapping("/addjob")
    public String addJob(){

        return "addjob";
    }

    @PostMapping("/handleForm")
    public String handeleForm(@ModelAttribute JobPost jobPost, Model model){
        model.addAttribute("jobPost", jobPost);
        service.addJobs(jobPost);
        return "success";
    }

@RequestMapping("/viewalljobs")
public String viewJobs(Model m){
        System.out.println("In view all jobs");
        List<JobPost> jobs = service.getAllJobs();
        m.addAttribute("jobPosts", jobs);

        return "viewalljobs";
    }

}
