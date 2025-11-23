package com.bookstore.dto;

import org.springframework.web.multipart.MultipartFile;

public class UploadsDTO {
    private String[] names;
    private MultipartFile[] files;

    public UploadsDTO() {
    }

    public UploadsDTO(String[] names, MultipartFile[] files) {
        this.names = names;
        this.files = files;
    }

    public String[] getNames() {
        return names;
    }

    public void setNames(String[] names) {
        this.names = names;
    }

    public MultipartFile[] getFiles() {
        return files;
    }

    public void setFiles(MultipartFile[] files) {
        this.files = files;
    }
}
