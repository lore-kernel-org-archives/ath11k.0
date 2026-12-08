Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64AC5606A33F
	for <ath11k@archiver.kernel.org>; Tue,  8 Dec 2026 15:55:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tlMV9RC7;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=2piLxcfQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8/0BdzaiMiMXJpNJ1woRgw/zLDtdeSppCfaOm7T2NEo=; b=tlMV9RC7S7O9Je
	1etOQScZFK+p4+Lc1PNFcSF8MgNIEf0Hc6XQk0HmU6SkHk7JjajbdpUtyP3qqJrFnCD3gHcrQiJKF
	cd6jykiSEm+p5bqLdKSIemYIrFA5zrj/cIkX+LSuHU5VXAggjR7mOesl4YCIOKIGQahc3+3B7ASP/
	Qgx2axofHk0S8cDPKwfFY/WVmvULrXwc0F7/jPRRL/+tnYa/PLlwBTaMgmQHqTh1zu3l8VXzR5spK
	L6hcUCm97lpBJF3dlOr97dRo6F9UwboG3IxWMz4aFCX4wNRfMthhub8t0HCSZ3/2BCmYdbR5Z+BZI
	agVeEqggbxTqssGpEIIQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxXa-00000009VtI-0RKr;
	Tue, 08 Dec 2026 15:55:42 +0000
Received: from mail-m49197.qiye.163.com ([45.254.49.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxXU-00000009Vkx-1e87
	for ath11k@lists.infradead.org;
	Tue, 08 Dec 2026 15:55:38 +0000
Received: from localhost.localdomain (unknown [121.15.210.154])
	by smtp.qiye.163.com (Hmail) with ESMTP id 702ddedce;
	Tue, 8 Dec 2026 23:55:21 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH 2/3] wifi: ath11k: validate ext_hal_reg_caps count against num_phy
Date: Tue,  8 Dec 2026 23:55:17 +0800
Message-ID: <20261208155518.34544-3-hujt25@mail2.sysu.edu.cn>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208155518.34544-1-hujt25@mail2.sysu.edu.cn>
References: <20261208155518.34544-1-hujt25@mail2.sysu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2565ddb3f03a1kunm1e5642b0775b
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCGEkYVh5NHk1PH0kfQkkYTFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKSUpVSk5VSUpLVUpOT1lXWRYaDxIVHRRZQVlLVUtVS1VLWQ
	Y+
DKIM-Signature: a=rsa-sha256;
	b=2piLxcfQbxYVfhv/fLv4FUujINnaPcZBNhSDuJHZc3N1KMg3GHxXewn/pRvbS6+EFQSpzDL/IUaUxGHNXzy8YN1IsDCtgAdk5gnAyKK8TC+YRzyWH4dNfwnnk9DNsGl7OOD0/2Dqa4GSn41jJJOlUAOTyLpocyb2FMdCD3zOjAM=; s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1;
	bh=8/0BdzaiMiMXJpNJ1woRgw/zLDtdeSppCfaOm7T2NEo=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_075536_700587_7B130729 
X-CRM114-Status: GOOD (  10.09  )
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath11k_wmi_tlv_ext_hal_reg_caps_parse() rejects arrays containing more
than param.num_phy elements, but ath11k_wmi_tlv_ext_hal_reg_caps() never
verifies that at least param.num_phy elements were actually present in
the WMI_TAG_HAL_REG_CAPABILITIES_EXT array before iterating up to
param.num_phy and indexing wmi_ext_reg_cap[i].

A malformed WMI_SERVICE_READY_EXT_EVENTID event advertising a larger
num_phy than the number of TLV elements present causes an out-of-bounds
read past the skb buffer in ath11k_pull_reg_cap_svc_rdy_ext(). In
addition, WMI_TAG_HAL_REG_CAPABILITIES_EXT has no minimum length check,
and ath11k_pull_reg_cap_svc_rdy_ext() truncated the u32 loop index i to
u8 phy_idx.

Validate the element TLV length, reject mismatches between
n_ext_hal_reg_caps and param.num_phy, and widen phy_idx to u32.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Cc: stable@vger.kernel.org
Signed-off-by: Juntao Hu <hujt25@mail2.sysu.edu.cn>
---
 drivers/net/wireless/ath/ath11k/wmi.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/wmi.c b/drivers/net/wireless/ath/ath11k/wmi.c
index 7259d81..6695b3f 100644
--- a/drivers/net/wireless/ath/ath11k/wmi.c
+++ b/drivers/net/wireless/ath/ath11k/wmi.c
@@ -495,7 +495,7 @@ static int
 ath11k_pull_reg_cap_svc_rdy_ext(struct ath11k_pdev_wmi *wmi_handle,
 				struct wmi_soc_hal_reg_capabilities *reg_caps,
 				struct wmi_hal_reg_capabilities_ext *wmi_ext_reg_cap,
-				u8 phy_idx,
+				u32 phy_idx,
 				struct ath11k_hal_reg_capabilities_ext *param)
 {
 	struct wmi_hal_reg_capabilities_ext *ext_reg_cap;
@@ -4840,6 +4840,9 @@ static int ath11k_wmi_tlv_ext_hal_reg_caps_parse(struct ath11k_base *soc,
 	if (tag != WMI_TAG_HAL_REG_CAPABILITIES_EXT)
 		return -EPROTO;
 
+	if (len < sizeof(struct wmi_hal_reg_capabilities_ext) - sizeof(u32))
+		return -EPROTO;
+
 	if (svc_rdy_ext->n_ext_hal_reg_caps >= svc_rdy_ext->param.num_phy)
 		return -ENOBUFS;
 
@@ -4866,6 +4869,13 @@ static int ath11k_wmi_tlv_ext_hal_reg_caps(struct ath11k_base *soc,
 		return ret;
 	}
 
+	if (svc_rdy_ext->n_ext_hal_reg_caps != svc_rdy_ext->param.num_phy) {
+		ath11k_warn(soc, "reg cap count mismatch: got %u, expected %u\n",
+			    svc_rdy_ext->n_ext_hal_reg_caps,
+			    svc_rdy_ext->param.num_phy);
+		return -EPROTO;
+	}
+
 	for (i = 0; i < svc_rdy_ext->param.num_phy; i++) {
 		ret = ath11k_pull_reg_cap_svc_rdy_ext(wmi_handle,
 						      svc_rdy_ext->soc_hal_reg_caps,
-- 
2.34.1


