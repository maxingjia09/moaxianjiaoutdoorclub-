package generator.domain;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import java.math.BigDecimal;
import java.util.Date;
import lombok.Data;

/**
 * 俱乐部表
 * @TableName clubs
 */
@TableName(value ="clubs")
@Data
public class Clubs {
    /**
     * 俱乐部ID
     */
    @TableId(type = IdType.AUTO)
    private Integer id;

    /**
     * 俱乐部名称
     */
    private String name;

    /**
     * 俱乐部Logo URL
     */
    private String logo;

    /**
     * 俱乐部图片URL
     */
    private String image;

    /**
     * 评分
     */
    private BigDecimal rating;

    /**
     * 评价数量
     */
    private Integer reviewcount;

    /**
     * 成立时间
     */
    private String founded;

    /**
     * 经验年限
     */
    private String experience;

    /**
     * 向导数量
     */
    private String guides;

    /**
     * 俱乐部描述
     */
    private String description;

    /**
     * 联系电话
     */
    private String contactphone;

    /**
     * 联系邮箱
     */
    private String contactemail;

    /**
     * 地址
     */
    private String address;

    /**
     * 状态
     */
    private Object status;

    /**
     * 创建时间
     */
    private Date createtime;

    /**
     * 更新时间
     */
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
        Clubs other = (Clubs) that;
        return (this.getId() == null ? other.getId() == null : this.getId().equals(other.getId()))
            && (this.getName() == null ? other.getName() == null : this.getName().equals(other.getName()))
            && (this.getLogo() == null ? other.getLogo() == null : this.getLogo().equals(other.getLogo()))
            && (this.getImage() == null ? other.getImage() == null : this.getImage().equals(other.getImage()))
            && (this.getRating() == null ? other.getRating() == null : this.getRating().equals(other.getRating()))
            && (this.getReviewcount() == null ? other.getReviewcount() == null : this.getReviewcount().equals(other.getReviewcount()))
            && (this.getFounded() == null ? other.getFounded() == null : this.getFounded().equals(other.getFounded()))
            && (this.getExperience() == null ? other.getExperience() == null : this.getExperience().equals(other.getExperience()))
            && (this.getGuides() == null ? other.getGuides() == null : this.getGuides().equals(other.getGuides()))
            && (this.getDescription() == null ? other.getDescription() == null : this.getDescription().equals(other.getDescription()))
            && (this.getContactphone() == null ? other.getContactphone() == null : this.getContactphone().equals(other.getContactphone()))
            && (this.getContactemail() == null ? other.getContactemail() == null : this.getContactemail().equals(other.getContactemail()))
            && (this.getAddress() == null ? other.getAddress() == null : this.getAddress().equals(other.getAddress()))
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
        result = prime * result + ((getLogo() == null) ? 0 : getLogo().hashCode());
        result = prime * result + ((getImage() == null) ? 0 : getImage().hashCode());
        result = prime * result + ((getRating() == null) ? 0 : getRating().hashCode());
        result = prime * result + ((getReviewcount() == null) ? 0 : getReviewcount().hashCode());
        result = prime * result + ((getFounded() == null) ? 0 : getFounded().hashCode());
        result = prime * result + ((getExperience() == null) ? 0 : getExperience().hashCode());
        result = prime * result + ((getGuides() == null) ? 0 : getGuides().hashCode());
        result = prime * result + ((getDescription() == null) ? 0 : getDescription().hashCode());
        result = prime * result + ((getContactphone() == null) ? 0 : getContactphone().hashCode());
        result = prime * result + ((getContactemail() == null) ? 0 : getContactemail().hashCode());
        result = prime * result + ((getAddress() == null) ? 0 : getAddress().hashCode());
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
        sb.append(", logo=").append(logo);
        sb.append(", image=").append(image);
        sb.append(", rating=").append(rating);
        sb.append(", reviewcount=").append(reviewcount);
        sb.append(", founded=").append(founded);
        sb.append(", experience=").append(experience);
        sb.append(", guides=").append(guides);
        sb.append(", description=").append(description);
        sb.append(", contactphone=").append(contactphone);
        sb.append(", contactemail=").append(contactemail);
        sb.append(", address=").append(address);
        sb.append(", status=").append(status);
        sb.append(", createtime=").append(createtime);
        sb.append(", updatetime=").append(updatetime);
        sb.append("]");
        return sb.toString();
    }
}