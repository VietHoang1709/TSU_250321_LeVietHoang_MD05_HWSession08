package com.example.demo.service;

import com.example.demo.model.Student;
import com.example.demo.repository.StudentRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class StudentService {

    @Autowired
    private StudentRepository studentRepository;

    public List<Student> getAllStudents() {
        return studentRepository.findAll();
    }

    public void addStudent(Student student) {
        studentRepository.save(student);
    }
    public Student getStudentById(Long id) {
        return studentRepository.findById(id);
    }

    public void updateStudent(Student student) {
        studentRepository.update(student);
    }
    public void deleteStudent(Long id) {
        studentRepository.deleteById(id);
    }
}
