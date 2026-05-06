package com.outdoorclub.model.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import java.util.Date;
import lombok.Data;

/**
 * 活动表
 * @TableName activities
 */
@TableName(value ="activities")
@Data
public class Activities {
    /**
     * 活动ID
     */
    @TableId(type = IdType.AUTO)
    private Integer id;

    /**
     * 活动名称
     */
    private String name;

    /**
     * 活动类型
     */
    private String type;

    /**
     * 活动地点
     */
    private String location;

    /**
     * 活动描述
     */
    private String description;

    /**
     * 难度等级
     */
    private String difficulty;

    /**
     * 活动时长
     */
    private String duration;

    /**
     * 海拔（仅雪山攀登）
     */
    private String altitude;

    /**
     * 高度（仅攀岩）
     */
    private String height;

    /**
     * 活动图片URL
     */
    private String image;

    /**
     * 最大参与人数
     */
    @TableField("maxParticipants")
    private Integer maxParticipants;

    /**
     * 当前参与人数
     */
    @TableField("currentParticipants")
    private Integer currentParticipants;

    /**
     * 活动状态
     */
    private String status;

    /**
     * 创建时间
     */
    @TableField("createTime")
    private Date createTime;

    /**
     * 更新时间
     */
    @TableField("updateTime")
    private Date updateTime;
}
