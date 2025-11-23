package com.bookstore.utils;

import com.bookstore.dto.UploadDTO;
import com.bookstore.dto.UploadsDTO;
import org.springframework.core.io.Resource;
import org.springframework.core.io.UrlResource;
import org.springframework.web.multipart.MultipartFile;

import java.io.File;
import java.io.IOException;
import java.net.MalformedURLException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Objects;
import java.util.stream.Stream;

public class FileUtils {
    public static File fileFolder = new File("resources/static/images");
    public static final String IMAGE_FOLDER = fileFolder.getAbsoluteFile().toString();
    private Path root;

    // Upload file image to folder "image"
    public FileUtils() {
        this.root = new File(IMAGE_FOLDER).getAbsoluteFile().toPath();
        if (!Files.exists(root)) {
            try {
                Files.createDirectories(root);
            } catch (IOException e) {
                e.printStackTrace();
            }
        }
    }

    // Upload file image to children folder in folder "image"
    public FileUtils(String folder) {
        this.root = new File(IMAGE_FOLDER + "/" + folder).getAbsoluteFile().toPath();
        if (!Files.exists(root)) {
            try {
                Files.createDirectories(root);
            } catch (IOException e) {
                e.printStackTrace();
            }
        }
    }

    // Upload file image to another folder
    public FileUtils(Path root) {
        this.root = root;
        if (!Files.exists(root)) {
            try {
                Files.createDirectories(root);
            } catch (IOException e) {
                e.printStackTrace();
            }
        }
    }

    public void save(UploadDTO upload) {
        try {
            Path path = this.root.resolve(Objects.requireNonNull(upload.getName()));
            File fileIsExists = new File(path.toString());
            if (fileIsExists.exists()) {
                Files.delete(path);
            }
            Files.copy(upload.getFile().getInputStream(), path);
        } catch (Exception e) {
            throw new RuntimeException(e.getMessage());
        }
    }

    public void saveMultiFile(UploadsDTO uploads) {
        ArrayList<UploadDTO> uploadDTOs = new ArrayList<>();
        for (int i = 0; i < uploads.getNames().length; i++) {
            uploadDTOs.add(new UploadDTO(uploads.getNames()[i], uploads.getFiles()[i]));
        }
        for (UploadDTO upload : uploadDTOs) {
            save(upload);
        }
    }

    public void delete(String filename) {
        try {
            Path file = this.root.resolve(filename);
            Resource resource = new UrlResource(file.toUri());
            if (resource.exists() || resource.isReadable()) {
                Files.delete(this.root.resolve(file));
            } else {
                System.out.println(this.root.resolve(file));
                throw new RuntimeException("Could not delete the file!");
            }
        } catch (MalformedURLException e) {
            throw new RuntimeException("Error: " + e.getMessage());
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    public void deleteMultiFile(String[] filenames) {
        for (String filename : filenames) {
            delete(filename);
        }
    }

    public Resource load(String filename) {
        try {
            Path file = this.root.resolve(filename);
            Resource resource = new UrlResource(file.toUri());
            if (resource.exists() || resource.isReadable()) {
                return resource;
            } else {
                throw new RuntimeException("Could not read the file!");
            }
        } catch (MalformedURLException e) {
            throw new RuntimeException("Error: " + e.getMessage());
        }
    }

    public Stream<Path> loadAll() {
        try {
            return Files.walk(this.root, 1).filter(path -> !path.equals(this.root)).map(this.root::relativize);
        } catch (IOException e) {
            throw new RuntimeException("Could not load the files!");
        }
    }

    public Path getRoot() {
        return root;
    }

    public void setRoot(Path root) {
        this.root = root;
    }
}