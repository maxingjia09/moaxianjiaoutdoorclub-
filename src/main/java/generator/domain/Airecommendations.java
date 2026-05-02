package generator.domain;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import java.util.Date;
import lombok.Data;

/**
 * AI推荐记录表
 * @TableName airecommendations
 */
@TableName(value ="airecommendations")
@Data
public class Airecommendations {
    /**
     * 推荐ID
     */
    @TableId(type = IdType.AUTO)
    private Integer id;

    /**
     * 用户ID
     */
    private Long userid;

    /**
     * 用户信息（JSON）
     */
    private Object userinfo;

    /**
     * 推荐结果（JSON）
     */
    private Object recommendations;

    /**
     * 推荐类型
     */
    private Object recommendationtype;

    /**
     * 创建时间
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
        Airecommendations other = (Airecommendations) that;
        return (this.getId() == null ? other.getId() == null : this.getId().equals(other.getId()))
            && (this.getUserid() == null ? other.getUserid() == null : this.getUserid().equals(other.getUserid()))
            && (this.getUserinfo() == null ? other.getUserinfo() == null : this.getUserinfo().equals(other.getUserinfo()))
            && (this.getRecommendations() == null ? other.getRecommendations() == null : this.getRecommendations().equals(other.getRecommendations()))
            && (this.getRecommendationtype() == null ? other.getRecommendationtype() == null : this.getRecommendationtype().equals(other.getRecommendationtype()))
            && (this.getCreatetime() == null ? other.getCreatetime() == null : this.getCreatetime().equals(other.getCreatetime()));
    }

    @Override
    public int hashCode() {
        final int prime = 31;
        int result = 1;
        result = prime * result + ((getId() == null) ? 0 : getId().hashCode());
        result = prime * result + ((getUserid() == null) ? 0 : getUserid().hashCode());
        result = prime * result + ((getUserinfo() == null) ? 0 : getUserinfo().hashCode());
        result = prime * result + ((getRecommendations() == null) ? 0 : getRecommendations().hashCode());
        result = prime * result + ((getRecommendationtype() == null) ? 0 : getRecommendationtype().hashCode());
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
        sb.append(", userid=").append(userid);
        sb.append(", userinfo=").append(userinfo);
        sb.append(", recommendations=").append(recommendations);
        sb.append(", recommendationtype=").append(recommendationtype);
        sb.append(", createtime=").append(createtime);
        sb.append("]");
        return sb.toString();
    }
}