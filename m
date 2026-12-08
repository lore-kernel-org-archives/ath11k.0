Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27D8F60A2637
	for <ath11k@archiver.kernel.org>; Tue,  8 Dec 2026 15:55:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EDbh7sGf;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=EMRfDOM9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=iexIZycL8QWQTunHTawgGzZzw50MmE9npPghdC1QyLQ=; b=EDbh7sGfnu/ULR
	UqGnz5kf1WHUNWOYSb478xQpYxOpbfk9XXSrOutXnk70eGl0LVCd5/SpacIrWlGdHDA3jxnd261NN
	MlH6lTTEfndpBrbgeDb/8mME+Y1eWcHUmygG/gY1as9KJyeblwA1JLi8WMoKfKhHAJaoYZ5QyYAIv
	Ytsu48Bf5g+1oD/iyCz9gTM1FDqwG2WQDVzWrX2hrooc0gZxYUvF0PKN+UqQARJeCIMWU3nCyRKmq
	FaRCT2EC9XdMffRNNIJXTv2kpRXM0OVzVmugYkqhvFRHTfMyYa2W0mNad37GiyxqmpMSBaG0HYV6O
	GbYHqMDihWEnGls8URZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxXW-00000009VoJ-3Bpj;
	Tue, 08 Dec 2026 15:55:38 +0000
Received: from mail-m49198.qiye.163.com ([45.254.49.198])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxXO-00000009Vky-1Wqo
	for ath11k@lists.infradead.org;
	Tue, 08 Dec 2026 15:55:37 +0000
Received: from localhost.localdomain (unknown [121.15.210.154])
	by smtp.qiye.163.com (Hmail) with ESMTP id 702ddc712;
	Tue, 8 Dec 2026 23:55:20 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH 1/3] wifi: ath11k: validate hw_mode_id in ath11k_wmi_tlv_hw_mode_caps()
Date: Tue,  8 Dec 2026 23:55:16 +0800
Message-ID: <20261208155518.34544-2-hujt25@mail2.sysu.edu.cn>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208155518.34544-1-hujt25@mail2.sysu.edu.cn>
References: <20261208155518.34544-1-hujt25@mail2.sysu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2565dd77e03a1kunm1e5642b07759
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZQx9IVkxMSEkYSh0eGEpJSlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKSUpVSk5VSUpLVUpOT1lXWRYaDxIVHRRZQVlLVUtVS1VLWQ
	Y+
DKIM-Signature: a=rsa-sha256;
	b=EMRfDOM9z7m++by1aJmv3VMex+yZ3U3MCq7zDp0B/WOAkfYdC4n92Pxjf67aWlm7lyc7CJCpihCJC0iAtYB+gXVadiYq6O1So4aPHO7kLaGWlrCEF5htMti1weCPdfROucJrSK8sd9SVF5bNj65xWGG1hKs3Uua1DCvi/QfXc+w=; s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1;
	bh=iexIZycL8QWQTunHTawgGzZzw50MmE9npPghdC1QyLQ=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_075534_774872_949FD0D5 
X-CRM114-Status: UNSURE (   9.06  )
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

In ath11k_wmi_tlv_hw_mode_caps(), the firmware-supplied u32 hw_mode_id
from WMI_TAG_HW_MODE_CAPABILITIES is used directly to index the static
ath11k_hw_mode_pri_map[] array (which has WMI_HOST_HW_MODE_MAX + 1
entries) without bounds validation. A malformed or malicious
WMI_SERVICE_READY_EXT_EVENTID event with hw_mode_id >=
WMI_HOST_HW_MODE_MAX triggers an out-of-bounds read in softirq context
and can panic the kernel. In addition, WMI_TAG_HW_MODE_CAPABILITIES has
no minimum length policy, so a truncated TLV can cause an out-of-bounds
read via container_of().

Validate the TLV payload length in ath11k_wmi_tlv_hw_mode_caps_parse()
and skip entries with hw_mode_id >= WMI_HOST_HW_MODE_MAX in
ath11k_wmi_tlv_hw_mode_caps() so unsupported future hardware modes do
not break valid ones while out-of-bounds indexing is prevented.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Cc: stable@vger.kernel.org
Signed-off-by: Juntao Hu <hujt25@mail2.sysu.edu.cn>
---
 drivers/net/wireless/ath/ath11k/wmi.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/wmi.c b/drivers/net/wireless/ath/ath11k/wmi.c
index 08fd679..7259d81 100644
--- a/drivers/net/wireless/ath/ath11k/wmi.c
+++ b/drivers/net/wireless/ath/ath11k/wmi.c
@@ -4740,6 +4740,9 @@ static int ath11k_wmi_tlv_hw_mode_caps_parse(struct ath11k_base *soc,
 	if (tag != WMI_TAG_HW_MODE_CAPABILITIES)
 		return -EPROTO;
 
+	if (len < sizeof(*hw_mode_cap) - sizeof(hw_mode_cap->tlv_header))
+		return -EPROTO;
+
 	if (svc_rdy_ext->n_hw_mode_caps >= svc_rdy_ext->param.num_hw_modes)
 		return -ENOBUFS;
 
@@ -4776,9 +4779,14 @@ static int ath11k_wmi_tlv_hw_mode_caps(struct ath11k_base *soc,
 		return ret;
 	}
 
-	i = 0;
-	while (i < svc_rdy_ext->n_hw_mode_caps) {
+	for (i = 0; i < svc_rdy_ext->n_hw_mode_caps; i++) {
 		hw_mode_caps = &svc_rdy_ext->hw_mode_caps[i];
+		if (hw_mode_caps->hw_mode_id >= WMI_HOST_HW_MODE_MAX) {
+			ath11k_dbg(soc, ATH11K_DBG_WMI,
+				   "skipping unsupported hw_mode_id %u\n",
+				   hw_mode_caps->hw_mode_id);
+			continue;
+		}
 		mode = hw_mode_caps->hw_mode_id;
 		pref = soc->wmi_ab.preferred_hw_mode;
 
@@ -4786,7 +4794,6 @@ static int ath11k_wmi_tlv_hw_mode_caps(struct ath11k_base *soc,
 			svc_rdy_ext->pref_hw_mode_caps = *hw_mode_caps;
 			soc->wmi_ab.preferred_hw_mode = mode;
 		}
-		i++;
 	}
 
 	ath11k_dbg(soc, ATH11K_DBG_WMI, "preferred_hw_mode:%d\n",
-- 
2.34.1


