package com.otoiro.learning.controller;

import com.otoiro.learning.pojo.Result;
import com.otoiro.learning.utils.LocalFileStorageOperator;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.multipart.MultipartFile;

@Slf4j
@RestController
public class UploadController {

    @Autowired
    private LocalFileStorageOperator localFileStorageOperator;

    @PostMapping("/upload")
    public Result upload(MultipartFile file) throws Exception {
        log.info("文件上传: {}", file.getOriginalFilename());

        //将文件保存到本地 uploads 目录
        String url = localFileStorageOperator.upload(file.getBytes(), file.getOriginalFilename());
        log.info("文件上传成功, url: {}", url);

        return Result.success(url);
    }

}
