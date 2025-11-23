package com.bookstore.service;

import com.bookstore.dto.UploadDTO;
import com.bookstore.dto.UploadsDTO;
import com.bookstore.utils.FileUtils;
import org.springframework.core.io.Resource;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.multipart.MultipartFile;

import java.nio.file.Path;
import java.util.stream.Stream;

@Service
@Transactional
public class FileService {
    public void save(UploadDTO upload) {
        new FileUtils().save(upload);
    }

    public void saveMultiFile(UploadsDTO uploads) {
        new FileUtils().saveMultiFile(uploads);
    }

    public void delete(String filename) {
        new FileUtils().delete(filename);
    }

    public Resource load(String filename) {
        return new FileUtils().load(filename);
    }

    public Stream<Path> loadAll() {
        return new FileUtils().loadAll();
    }
}
