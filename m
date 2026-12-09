Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85D4B606A329
	for <ath11k@archiver.kernel.org>; Wed,  9 Dec 2026 19:33:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2GrHW1lk;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=STdn/hZZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Zc2pmdZIGv7e60Gkws01FsI4Yu/gOJoFCmWxIWvhoZY=; b=2GrHW1lkKWgqOa
	txtxPydYWHMJg+FafZH5iXGXH+vwRpPrEG739oavsXByA/6z/CvnpOQ7JbWeloEcVOFfT1IqRDnou
	73CEnZ2ne2eG5NoWkc3OvsXDGtQauPRLgSoA0fXN+Ve+Lo931ZX7WdouQ00HxCf7ScCudG5yOw3NO
	wr6ZTAytbOKiZ68rWhxk1VzZ32Utkv3R5RZu6g/sHWBxvjW7vaF3QGYl4xtVyyHkRmVBiRqMpQQR5
	UpTlDHh8YLJfqwAoRBVScjMx/EzdBiDwHwpQrYaD3+ZtotnyktrV2OZN61GJxldj8/7uiK2umMyK4
	ifp29JO70KYha1qKgf6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNPW-0000000D9ci-2ZMW;
	Wed, 09 Dec 2026 19:33:06 +0000
Received: from mail-m49197.qiye.163.com ([45.254.49.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNPU-0000000D9aP-043M
	for ath11k@lists.infradead.org;
	Wed, 09 Dec 2026 19:33:05 +0000
Received: from localhost.localdomain (unknown [121.15.210.154])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7057b6440;
	Thu, 10 Dec 2026 03:28:00 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH 2/2] wifi: ath11k: return on invalid mem_seg_len in ath11k_qmi_msg_mem_request_cb()
Date: Thu, 10 Dec 2026 03:27:58 +0800
Message-ID: <20261209192758.65749-3-hujt25@mail2.sysu.edu.cn>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261209192758.65749-1-hujt25@mail2.sysu.edu.cn>
References: <20261209192758.65749-1-hujt25@mail2.sysu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa25c46e86c03a1kunmcdcb032a5aa52
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCQ0sYVhodTx0dTUJPHh8eHlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKSUpVSk5VSUpLVUpOT1lXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=STdn/hZZQ8XxUYFNQ9U7e9yuXVlngPjK1EKK+YJMPsyhTkD8EcDbNhSrg3U/5gbkZrD2tYWbaBPSf814nErQ385sHcY29MD2L4R0abLkEK4+6xTEoEbsOGEk/LOP4C4x8KSqEiAY2pRBwa7VOL+lUoCCrx1kx7XuaIJS+IJ6qeU=; s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1;
	bh=Zc2pmdZIGv7e60Gkws01FsI4Yu/gOJoFCmWxIWvhoZY=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_113304_225621_DC5ED0B0 
X-CRM114-Status: UNSURE (   8.42  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-BeenThere: ath11k@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <ath11k.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/ath11k/>
List-Post: <mailto:ath11k@lists.infradead.org>
List-Help: <mailto:ath11k-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/ath11k>,
 <mailto:ath11k-request@lists.infradead.org?subject=subscribe>
Sender: "ath11k" <ath11k-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath11k_qmi_msg_mem_request_cb() checks whether msg->mem_seg_len is zero or
exceeds ATH11K_QMI_WLANFW_MAX_NUM_MEM_SEG_V01 (52), but only logs a
warning and continues executing. It then stores the unchecked length in
ab->qmi.mem_seg_count and loops up to qmi->mem_seg_count, reading past
msg->mem_seg[52] (triggering a KASAN slab-out-of-bounds read in the QMI
decoded message buffer) and writing past ab->qmi.target_mem[52] inside
struct ath11k_base, with the oversized count also propagating to
ath11k_qmi_alloc_target_mem_chunk() and
ath11k_qmi_respond_fw_mem_request().

Return early after logging the warning when msg->mem_seg_len is out of
range.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Cc: stable@vger.kernel.org
Signed-off-by: Juntao Hu <hujt25@mail2.sysu.edu.cn>
---
 drivers/net/wireless/ath/ath11k/qmi.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/qmi.c b/drivers/net/wireless/ath/ath11k/qmi.c
index 7dc0733..a0e3e1e 100644
--- a/drivers/net/wireless/ath/ath11k/qmi.c
+++ b/drivers/net/wireless/ath/ath11k/qmi.c
@@ -3031,9 +3031,11 @@ static void ath11k_qmi_msg_mem_request_cb(struct qmi_handle *qmi_hdl,
 	ath11k_dbg(ab, ATH11K_DBG_QMI, "firmware request memory request\n");
 
 	if (msg->mem_seg_len == 0 ||
-	    msg->mem_seg_len > ATH11K_QMI_WLANFW_MAX_NUM_MEM_SEG_V01)
+	    msg->mem_seg_len > ATH11K_QMI_WLANFW_MAX_NUM_MEM_SEG_V01) {
 		ath11k_warn(ab, "invalid memory segment length: %u\n",
 			    msg->mem_seg_len);
+		return;
+	}
 
 	ab->qmi.mem_seg_count = msg->mem_seg_len;
 
-- 
2.34.1


