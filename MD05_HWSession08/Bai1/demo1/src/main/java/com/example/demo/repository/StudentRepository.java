package com.example.demo.repository;

import com.example.demo.model.Student;
import org.springframework.stereotype.Repository;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

@Repository
public class StudentRepository {

    private List<Student> students = new ArrayList<>(Arrays.asList(
            new Student(1L, "Nguyen Van A", "a@example.com", LocalDate.of(2000, 1, 10)),
            new Student(2L, "Tran Thi B", "b@example.com", LocalDate.of(2001, 5, 20)),
            new Student(3L, "Le Van C", "c@example.com", LocalDate.of(1999, 11, 30))
    ));

    public List<Student> findAll() {
        return students;
    }

    public void save(Student student) {
        long newId = students.size() > 0 ? students.get(students.size() - 1).getId() + 1 : 1;
        student.setId(newId);
        students.add(student);
    }
    public Student findById(Long id) {
        for (Student student : students) {
            if (student.getId().equals(id)) {
                return student;
            }
        }
        return null;
    }

    public void update(Student updatedStudent) {
        for (int i = 0; i < students.size(); i++) {
            if (students.get(i).getId().equals(updatedStudent.getId())) {
                students.set(i, updatedStudent);
                return;
            }
        }
    }
    public void deleteById(Long id) {
        students.removeIf(student -> student.getId().equals(id));
    }
}
