package com.outdoorclub.controller;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.outdoorclub.model.entity.Certificates;
import com.outdoorclub.service.CertificatesService;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;
import java.util.List;

/**
 * 证书控制器
 */
@RestController
@RequestMapping("/certificate")
public class CertificateController {

    @Resource
    private CertificatesService certificatesService;

    /**
     * 获取所有证书列表
     */
    @GetMapping("/list")
    public List<Certificates> getAllCertificates() {
        return certificatesService.list();
    }

    /**
     * 根据用户ID获取证书列表
     */
    @GetMapping("/list/user/{userId}")
    public List<Certificates> getCertificatesByUserId(@PathVariable Long userId) {
        QueryWrapper<Certificates> queryWrapper = new QueryWrapper<>();
        queryWrapper.eq("userid", userId);
        return certificatesService.list(queryWrapper);
    }

    /**
     * 根据课程ID获取证书列表
     */
    @GetMapping("/list/course/{courseId}")
    public List<Certificates> getCertificatesByCourseId(@PathVariable Integer courseId) {
        QueryWrapper<Certificates> queryWrapper = new QueryWrapper<>();
        queryWrapper.eq("courseid", courseId);
        return certificatesService.list(queryWrapper);
    }

    /**
     * 根据ID获取证书详情
     */
    @GetMapping("/detail/{id}")
    public Certificates getCertificateById(@PathVariable Integer id) {
        return certificatesService.getById(id);
    }

    /**
     * 根据证书编号获取证书
     */
    @GetMapping("/detail/number/{certificateNumber}")
    public Certificates getCertificateByNumber(@PathVariable String certificateNumber) {
        QueryWrapper<Certificates> queryWrapper = new QueryWrapper<>();
        queryWrapper.eq("certificatenumber", certificateNumber);
        return certificatesService.getOne(queryWrapper);
    }

    /**
     * 创建证书
     */
    @PostMapping("/add")
    public boolean createCertificate(@RequestBody Certificates certificates) {
        return certificatesService.save(certificates);
    }

    /**
     * 更新证书
     */
    @PutMapping("/update/{id}")
    public boolean updateCertificate(@PathVariable Integer id, @RequestBody Certificates certificates) {
        certificates.setId(id);
        return certificatesService.updateById(certificates);
    }

    /**
     * 删除证书
     */
    @DeleteMapping("/delete/{id}")
    public boolean deleteCertificate(@PathVariable Integer id) {
        return certificatesService.removeById(id);
    }

    /**
     * 批量删除证书
     */
    @DeleteMapping("/delete/batch")
    public boolean deleteCertificates(@RequestBody List<Integer> ids) {
        return certificatesService.removeByIds(ids);
    }
}
