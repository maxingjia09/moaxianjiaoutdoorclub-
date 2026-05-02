package generator.domain;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import java.util.Date;
import lombok.Data;

/**
 * 俱乐部优势表
 * @TableName clubhighlights
 */
@TableName(value ="clubhighlights")
@Data
public class Clubhighlights {
    /**
     * 优势ID
     */
    @TableId(type = IdType.AUTO)
    private Integer id;

    /**
     * 俱乐部ID
     */
    private Integer clubid;

    /**
     * 优势文本
     */
    private String highlighttext;

    /**
     * 排序
     */
    private Integer sortorder;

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
        Clubhighlights other = (Clubhighlights) that;
        return (this.getId() == null ? other.getId() == null : this.getId().equals(other.getId()))
            && (this.getClubid() == null ? other.getClubid() == null : this.getClubid().equals(other.getClubid()))
            && (this.getHighlighttext() == null ? other.getHighlighttext() == null : this.getHighlighttext().equals(other.getHighlighttext()))
            && (this.getSortorder() == null ? other.getSortorder() == null : this.getSortorder().equals(other.getSortorder()))
            && (this.getCreatetime() == null ? other.getCreatetime() == null : this.getCreatetime().equals(other.getCreatetime()));
    }

    @Override
    public int hashCode() {
        final int prime = 31;
        int result = 1;
        result = prime * result + ((getId() == null) ? 0 : getId().hashCode());
        result = prime * result + ((getClubid() == null) ? 0 : getClubid().hashCode());
        result = prime * result + ((getHighlighttext() == null) ? 0 : getHighlighttext().hashCode());
        result = prime * result + ((getSortorder() == null) ? 0 : getSortorder().hashCode());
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
        sb.append(", highlighttext=").append(highlighttext);
        sb.append(", sortorder=").append(sortorder);
        sb.append(", createtime=").append(createtime);
        sb.append("]");
        return sb.toString();
    }
}