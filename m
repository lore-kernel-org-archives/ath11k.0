Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42C40606A334
	for <ath11k@archiver.kernel.org>; Tue,  8 Dec 2026 15:55:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QxWk4cSY;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=ujoyJ8wJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=F9BY1FJ93j3T//x1HuPhfRSvKZxbzhDX8fYGcyMhXkE=; b=QxWk4cSYgGlgIw
	KWT/4Kbo+Jen7nckSuAeNjjtgWOliw3Oli3X3AwfS2pVzG7y+6iQdJ1kHg6BLdBg0YPB41Eq4nRNJ
	oc6xIRg1snYlU6L8rALoc6vN8NlMPluCqsFFoHvuZ67zTOPN1xa/dZ8/tNuteZavGI4WuxYfh4YAh
	/5quBJzqTy7xvQPhYGFx6SOUoBOPMCRMfU6I1OTR00iHzl3/l89Rgxq0Xy2rcP5+e9pKsvE7Sloeo
	rq6wZlpiuN8VHFClstAyNda1evEbT0NrednmUd8vkHuhF397P/ki/Y7UcPxigikAMG41dEX7esDCz
	wIbBhE1gSxQCqvvoW/SA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxXZ-00000009Vsm-40Xr;
	Tue, 08 Dec 2026 15:55:41 +0000
Received: from mail-m49198.qiye.163.com ([45.254.49.198])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxXO-00000009Vkz-1XDK
	for ath11k@lists.infradead.org;
	Tue, 08 Dec 2026 15:55:37 +0000
Received: from localhost.localdomain (unknown [121.15.210.154])
	by smtp.qiye.163.com (Hmail) with ESMTP id 702ddf003;
	Tue, 8 Dec 2026 23:55:22 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH 3/3] wifi: ath11k: validate wmi_mac_phy_caps and bounds in service ready ext
Date: Tue,  8 Dec 2026 23:55:18 +0800
Message-ID: <20261208155518.34544-4-hujt25@mail2.sysu.edu.cn>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208155518.34544-1-hujt25@mail2.sysu.edu.cn>
References: <20261208155518.34544-1-hujt25@mail2.sysu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2565ddebf03a1kunm1e5642b07760
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDHUwaVkxDQ08dHUtCHUwdSlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKSUpVSk5VSUpLVUpOT1lXWRYaDxIVHRRZQVlLVUtVS1VLWQ
	Y+
DKIM-Signature: a=rsa-sha256;
	b=ujoyJ8wJwB/LTvDsx8cwVpTFnhY029XRpt+diqUwP2ZxyHkawQN6mrrkDwtbQavCgGO+f+B5EAQhIhzSZygkvGycBJutOToX36reMCJfXxEjkdQYy3Jjybsbb410MTaiVFNrMqFuRD7uqbE1GB0eGZR563CJRx6cyT14JsY45Eg=; s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1;
	bh=F9BY1FJ93j3T//x1HuPhfRSvKZxbzhDX8fYGcyMhXkE=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_075536_204498_CEBC1FEC 
X-CRM114-Status: UNSURE (   9.83  )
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath11k_wmi_tlv_svc_rdy_ext_parse() processes TLVs in arrival order. If
WMI_TAG_SOC_HAL_REG_CAPABILITIES arrives before the
WMI_TAG_MAC_PHY_CAPABILITIES array (or when that array is omitted),
svc_rdy_ext->mac_phy_caps is still NULL when
ath11k_pull_mac_phy_cap_svc_ready_ext() is invoked. Because
ath11k_pull_mac_phy_cap_svc_ready_ext() does not check wmi_mac_phy_caps
for NULL, it immediately dereferences mac_phy_caps->pdev_id and panics
the kernel in softirq context.

In addition, ath11k_pull_mac_phy_cap_svc_ready_ext() iterated up to
hw_caps->num_hw_modes without bounding by svc->n_hw_mode_caps, and
indexed wmi_mac_phy_caps + phy_idx without checking phy_idx against
svc->n_mac_phy_caps.

Pass svc_rdy_ext directly (matching ath12k), check wmi_mac_phy_caps for
NULL, bound hw_idx by min(hw_caps->num_hw_modes, svc->n_hw_mode_caps),
and reject phy_idx >= svc->n_mac_phy_caps.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Cc: stable@vger.kernel.org
Signed-off-by: Juntao Hu <hujt25@mail2.sysu.edu.cn>
---
 drivers/net/wireless/ath/ath11k/wmi.c | 25 ++++++++++++-------------
 1 file changed, 12 insertions(+), 13 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/wmi.c b/drivers/net/wireless/ath/ath11k/wmi.c
index 6695b3f..43f2cba 100644
--- a/drivers/net/wireless/ath/ath11k/wmi.c
+++ b/drivers/net/wireless/ath/ath11k/wmi.c
@@ -366,24 +366,26 @@ static int ath11k_pull_svc_ready_ext(struct ath11k_pdev_wmi *wmi_handle,
 
 static int
 ath11k_pull_mac_phy_cap_svc_ready_ext(struct ath11k_pdev_wmi *wmi_handle,
-				      struct wmi_soc_mac_phy_hw_mode_caps *hw_caps,
-				      struct wmi_hw_mode_capabilities *wmi_hw_mode_caps,
-				      struct wmi_soc_hal_reg_capabilities *hal_reg_caps,
-				      struct wmi_mac_phy_capabilities *wmi_mac_phy_caps,
+				      struct wmi_tlv_svc_rdy_ext_parse *svc,
 				      u8 hw_mode_id, u8 phy_id,
 				      struct ath11k_pdev *pdev)
 {
+	struct wmi_soc_mac_phy_hw_mode_caps *hw_caps = svc->hw_caps;
+	struct wmi_hw_mode_capabilities *wmi_hw_mode_caps = svc->hw_mode_caps;
+	struct wmi_soc_hal_reg_capabilities *hal_reg_caps = svc->soc_hal_reg_caps;
+	struct wmi_mac_phy_capabilities *wmi_mac_phy_caps = svc->mac_phy_caps;
 	struct wmi_mac_phy_capabilities *mac_phy_caps;
 	struct ath11k_base *ab = wmi_handle->wmi_ab->ab;
 	struct ath11k_band_cap *cap_band;
 	struct ath11k_pdev_cap *pdev_cap = &pdev->cap;
-	u32 phy_map;
+	u32 phy_map, num_hw_modes;
 	u32 hw_idx, phy_idx = 0;
 
-	if (!hw_caps || !wmi_hw_mode_caps || !hal_reg_caps)
+	if (!hw_caps || !wmi_hw_mode_caps || !hal_reg_caps || !wmi_mac_phy_caps)
 		return -EINVAL;
 
-	for (hw_idx = 0; hw_idx < hw_caps->num_hw_modes; hw_idx++) {
+	num_hw_modes = min(hw_caps->num_hw_modes, svc->n_hw_mode_caps);
+	for (hw_idx = 0; hw_idx < num_hw_modes; hw_idx++) {
 		if (hw_mode_id == wmi_hw_mode_caps[hw_idx].hw_mode_id)
 			break;
 
@@ -394,11 +396,11 @@ ath11k_pull_mac_phy_cap_svc_ready_ext(struct ath11k_pdev_wmi *wmi_handle,
 		}
 	}
 
-	if (hw_idx == hw_caps->num_hw_modes)
+	if (hw_idx == num_hw_modes)
 		return -EINVAL;
 
 	phy_idx += phy_id;
-	if (phy_id >= hal_reg_caps->num_phy)
+	if (phy_id >= hal_reg_caps->num_phy || phy_idx >= svc->n_mac_phy_caps)
 		return -EINVAL;
 
 	mac_phy_caps = wmi_mac_phy_caps + phy_idx;
@@ -4918,10 +4920,7 @@ static int ath11k_wmi_tlv_ext_soc_hal_reg_caps_parse(struct ath11k_base *soc,
 
 	while (phy_id_map && soc->num_radios < MAX_RADIOS) {
 		ret = ath11k_pull_mac_phy_cap_svc_ready_ext(wmi_handle,
-							    svc_rdy_ext->hw_caps,
-							    svc_rdy_ext->hw_mode_caps,
-							    svc_rdy_ext->soc_hal_reg_caps,
-							    svc_rdy_ext->mac_phy_caps,
+							    svc_rdy_ext,
 							    hw_mode_id, soc->num_radios,
 							    &soc->pdevs[pdev_index]);
 		if (ret) {
-- 
2.34.1


