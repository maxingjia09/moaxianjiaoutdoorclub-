package com.outdoorclub.model.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.math.BigDecimal;

@Data
@TableName("routes")
public class Route {

    @TableId(type = IdType.AUTO)
    private Long id;
    private Long clubId;
    private String name;
    private BigDecimal price;
    private String description;
    private String difficulty;
    private String duration;
    private String location;

}
