package com.outdoorclub.model.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import java.math.BigDecimal;
import java.util.Date;
import lombok.Data;

/**
 * 课程表
 * @TableName courses
 */
@TableName(value ="courses")
@Data
public class Courses {
    /**
     * 课程ID
     */
    @TableId(type = IdType.AUTO)
    private Integer id;

    /**
     * 课程名称
     */
    private String name;

    /**
     * 课程图片URL
     */
    private String image;

    /**
     * 简短描述
     */
    @TableField("shortDescription")
    private String shortdescription;

    /**
     * 详细描述
     */
    @TableField("detailedDescription")
    private String detaileddescription;

    /**
     * 难度等级: beginner/intermediate/advanced
     */
    private String difficulty;

    /**
     * 课程时长
     */
    private String duration;

    /**
     * 前置要求
     */
    private String prerequisites;

    /**
     * 目标人群
     */
    @TableField("targetAudience")
    private String targetaudience;

    /**
     * 课程分类
     */
    private String category;

    /**
     * 价格
     */
    private BigDecimal price;

    /**
     * 最大参与人数
     */
    @TableField("maxParticipants")
    private Integer maxparticipants;

    /**
     * 当前参与人数
     */
    @TableField("currentParticipants")
    private Integer currentparticipants;

    /**
     * 课程状态: draft/published/closed/cancelled
     */
    private String status;

    /**
     * 创建时间
     */
    @TableField("createTime")
    private Date createtime;

    /**
     * 更新时间
     */
    @TableField("updateTime")
    private Date updatetime;

    @Override
    public boolean equals(Object that) {
        if (this == that) {
            return true;
        }
        if (that == null) {
            return false;
        }
        if (getClass() != that.getClass()) {
            return false;
        }
        Courses other = (Courses) that;
        return (this.getId() == null ? other.getId() == null : this.getId().equals(other.getId()))
            && (this.getName() == null ? other.getName() == null : this.getName().equals(other.getName()))
            && (this.getImage() == null ? other.getImage() == null : this.getImage().equals(other.getImage()))
            && (this.getShortdescription() == null ? other.getShortdescription() == null : this.getShortdescription().equals(other.getShortdescription()))
            && (this.getDetaileddescription() == null ? other.getDetaileddescription() == null : this.getDetaileddescription().equals(other.getDetaileddescription()))
            && (this.getDifficulty() == null ? other.getDifficulty() == null : this.getDifficulty().equals(other.getDifficulty()))
            && (this.getDuration() == null ? other.getDuration() == null : this.getDuration().equals(other.getDuration()))
            && (this.getPrerequisites() == null ? other.getPrerequisites() == null : this.getPrerequisites().equals(other.getPrerequisites()))
            && (this.getTargetaudience() == null ? other.getTargetaudience() == null : this.getTargetaudience().equals(other.getTargetaudience()))
            && (this.getCategory() == null ? other.getCategory() == null : this.getCategory().equals(other.getCategory()))
            && (this.getPrice() == null ? other.getPrice() == null : this.getPrice().equals(other.getPrice()))
            && (this.getMaxparticipants() == null ? other.getMaxparticipants() == null : this.getMaxparticipants().equals(other.getMaxparticipants()))
            && (this.getCurrentparticipants() == null ? other.getCurrentparticipants() == null : this.getCurrentparticipants().equals(other.getCurrentparticipants()))
            && (this.getStatus() == null ? other.getStatus() == null : this.getStatus().equals(other.getStatus()))
            && (this.getCreatetime() == null ? other.getCreatetime() == null : this.getCreatetime().equals(other.getCreatetime()))
            && (this.getUpdatetime() == null ? other.getUpdatetime() == null : this.getUpdatetime().equals(other.getUpdatetime()));
    }

    @Override
    public int hashCode() {
        final int prime = 31;
        int result = 1;
        result = prime * result + ((getId() == null) ? 0 : getId().hashCode());
        result = prime * result + ((getName() == null) ? 0 : getName().hashCode());
        result = prime * result + ((getImage() == null) ? 0 : getImage().hashCode());
        result = prime * result + ((getShortdescription() == null) ? 0 : getShortdescription().hashCode());
        result = prime * result + ((getDetaileddescription() == null) ? 0 : getDetaileddescription().hashCode());
        result = prime * result + ((getDifficulty() == null) ? 0 : getDifficulty().hashCode());
        result = prime * result + ((getDuration() == null) ? 0 : getDuration().hashCode());
        result = prime * result + ((getPrerequisites() == null) ? 0 : getPrerequisites().hashCode());
        result = prime * result + ((getTargetaudience() == null) ? 0 : getTargetaudience().hashCode());
        result = prime * result + ((getCategory() == null) ? 0 : getCategory().hashCode());
        result = prime * result + ((getPrice() == null) ? 0 : getPrice().hashCode());
        result = prime * result + ((getMaxparticipants() == null) ? 0 : getMaxparticipants().hashCode());
        result = prime * result + ((getCurrentparticipants() == null) ? 0 : getCurrentparticipants().hashCode());
        result = prime * result + ((getStatus() == null) ? 0 : getStatus().hashCode());
        result = prime * result + ((getCreatetime() == null) ? 0 : getCreatetime().hashCode());
        result = prime * result + ((getUpdatetime() == null) ? 0 : getUpdatetime().hashCode());
        return result;
    }

    @Override
    public String toString() {
        StringBuilder sb = new StringBuilder();
        sb.append(getClass().getSimpleName());
        sb.append(" [");
        sb.append("Hash = ").append(hashCode());
        sb.append(", id=").append(id);
        sb.append(", name=").append(name);
        sb.append(", image=").append(image);
        sb.append(", shortdescription=").append(shortdescription);
        sb.append(", detaileddescription=").append(detaileddescription);
        sb.append(", difficulty=").append(difficulty);
        sb.append(", duration=").append(duration);
        sb.append(", prerequisites=").append(prerequisites);
        sb.append(", targetaudience=").append(targetaudience);
        sb.append(", category=").append(category);
        sb.append(", price=").append(price);
        sb.append(", maxparticipants=").append(maxparticipants);
        sb.append(", currentparticipants=").append(currentparticipants);
        sb.append(", status=").append(status);
        sb.append(", createtime=").append(createtime);
        sb.append(", updatetime=").append(updatetime);
        sb.append("]");
        return sb.toString();
    }
}
