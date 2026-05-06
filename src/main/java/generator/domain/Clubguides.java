package generator.domain;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import java.math.BigDecimal;
import java.util.Date;
import lombok.Data;

/**
 * 俱乐部向导表
 * @TableName clubguides
 */
@TableName(value ="clubguides")
@Data
public class Clubguides {
    /**
     * 
     */
    @TableId(type = IdType.AUTO)
    private Integer id;

    /**
     * 
     */
    private Integer clubid;

    /**
     * 
     */
    private String name;

    /**
     * 
     */
    private String experience;

    /**
     * 
     */
    private String specialties;

    /**
     * 
     */
    private BigDecimal rating;

    /**
     * 
     */
    private Integer activities;

    /**
     * 
     */
    private String certifications;

    /**
     * 
     */
    private Object status;

    /**
     * 
     */
    private Date createtime;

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
        Clubguides other = (Clubguides) that;
        return (this.getId() == null ? other.getId() == null : this.getId().equals(other.getId()))
            && (this.getClubid() == null ? other.getClubid() == null : this.getClubid().equals(other.getClubid()))
            && (this.getName() == null ? other.getName() == null : this.getName().equals(other.getName()))
            && (this.getExperience() == null ? other.getExperience() == null : this.getExperience().equals(other.getExperience()))
            && (this.getSpecialties() == null ? other.getSpecialties() == null : this.getSpecialties().equals(other.getSpecialties()))
            && (this.getRating() == null ? other.getRating() == null : this.getRating().equals(other.getRating()))
            && (this.getActivities() == null ? other.getActivities() == null : this.getActivities().equals(other.getActivities()))
            && (this.getCertifications() == null ? other.getCertifications() == null : this.getCertifications().equals(other.getCertifications()))
            && (this.getStatus() == null ? other.getStatus() == null : this.getStatus().equals(other.getStatus()))
            && (this.getCreatetime() == null ? other.getCreatetime() == null : this.getCreatetime().equals(other.getCreatetime()));
    }

    @Override
    public int hashCode() {
        final int prime = 31;
        int result = 1;
        result = prime * result + ((getId() == null) ? 0 : getId().hashCode());
        result = prime * result + ((getClubid() == null) ? 0 : getClubid().hashCode());
        result = prime * result + ((getName() == null) ? 0 : getName().hashCode());
        result = prime * result + ((getExperience() == null) ? 0 : getExperience().hashCode());
        result = prime * result + ((getSpecialties() == null) ? 0 : getSpecialties().hashCode());
        result = prime * result + ((getRating() == null) ? 0 : getRating().hashCode());
        result = prime * result + ((getActivities() == null) ? 0 : getActivities().hashCode());
        result = prime * result + ((getCertifications() == null) ? 0 : getCertifications().hashCode());
        result = prime * result + ((getStatus() == null) ? 0 : getStatus().hashCode());
        result = prime * result + ((getCreatetime() == null) ? 0 : getCreatetime().hashCode());
        return result;
    }

    @Override
    public String toString() {
        StringBuilder sb = new StringBuilder();
        sb.append(getClass().getSimpleName());
        sb.append(" [");
        sb.append("Hash = ").append(hashCode());
        sb.append(", id=").append(id);
        sb.append(", clubid=").append(clubid);
        sb.append(", name=").append(name);
        sb.append(", experience=").append(experience);
        sb.append(", specialties=").append(specialties);
        sb.append(", rating=").append(rating);
        sb.append(", activities=").append(activities);
        sb.append(", certifications=").append(certifications);
        sb.append(", status=").append(status);
        sb.append(", createtime=").append(createtime);
        sb.append("]");
        return sb.toString();
    }
}