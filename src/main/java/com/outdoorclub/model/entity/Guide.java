package com.outdoorclub.model.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.math.BigDecimal;

@Data
@TableName("guides")
public class Guide {

    @TableId(type = IdType.AUTO)
    private Long id;
    private Long clubId;
    private String name;
    private String experience;
    private String specialties;
    private BigDecimal rating;
    private Integer activities;
    private String certifications;

}
