package com.bookstore.controller;

import com.bookstore.dto.Message;
import com.bookstore.dto.UploadDTO;
import com.bookstore.dto.UploadsDTO;
import com.bookstore.service.FileService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.core.io.Resource;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

@RestController
@RequestMapping("/files")
public class FileController extends AbstractController {
    private final FileService fileService;

    @Autowired
    public FileController(FileService fileService) {
        this.fileService = fileService;
    }

    @PostMapping(value = "/upload", consumes = MediaType.MULTIPART_FORM_DATA_VALUE)
    public ResponseEntity<?> uploadFile(UploadDTO upload) {
        try {
            fileService.save(upload);
            return ResponseEntity.ok(new Message("Uploaded the file successfully: " + upload.getName()));
        } catch (Exception e) {
            e.printStackTrace();
            return ResponseEntity.badRequest().body(new Message(e.getMessage()));
        }
    }

    @PostMapping(value = "/uploads", consumes = MediaType.MULTIPART_FORM_DATA_VALUE)
    public ResponseEntity<?> uploadMultiFile(UploadsDTO uploads) {
        try {
            fileService.saveMultiFile(uploads);
            return ResponseEntity.ok(new Message("Uploaded files successfully"));
        } catch (Exception e) {
            e.printStackTrace();
            return ResponseEntity.badRequest().body(new Message("Some thing was wrong " + e.getMessage()));
        }
    }

    @PostMapping(value = "/delete/{fileName}", produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<?> deleteFile(@PathVariable String fileName) {
        try {
            fileService.delete(fileName);
            return ResponseEntity.ok(new Message("Deleted file " + fileName));
        } catch (Exception e) {
            e.printStackTrace();
            return ResponseEntity.badRequest().body(new Message("Could not delete the file: " + fileName + "!"));
        }
    }

    @GetMapping("/get/{filename:.+}")
    public ResponseEntity<Resource> getFile(@PathVariable String filename) {
        Resource file = fileService.load(filename);
        return ResponseEntity.ok()
                .header(HttpHeaders.CONTENT_DISPOSITION, "attachment; filename=\"" + file.getFilename() + "\"").body(file);
    }
}
