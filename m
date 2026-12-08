Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2328360A2633
	for <ath11k@archiver.kernel.org>; Tue,  8 Dec 2026 15:55:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YUlXCvYh;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=RV7btyR/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0cYJfberiNbULASgSw+mfwC1HBIKTpib2tbym2730r0=; b=YUlXCvYhBcygvA
	Aqqxg8/ASt1O8+EcZ+1zQrZnF9i1Uw5/esy4Ep4B58a5eoeZ8bzGHVtosY2FiaAwKLGO27BbrxrwG
	jtKcouZEpU8BoTCSXXaIMeeoohu9mxv6gzKJWo9BbPqbpvZMcHJcUT6Nm8q2Vv6Adk4vHZL2HrEH1
	zw3ifKh34i6myYCQxLxFCQMNUTxSy+g5uGEHclvVGN32UA30aJB96i6zmOtRaPJ72gebzELAJ133b
	vt2XPTKK21MKgNiH7E0yi468sbMGDsVfwlyTfp5/Deaa32hG83OypUSuw1ZlU5Uzm9wyA2RnJ3b/I
	l0XXELEmycgnEuBMVChQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxXW-00000009VoB-2tVM;
	Tue, 08 Dec 2026 15:55:38 +0000
Received: from mail-m49197.qiye.163.com ([45.254.49.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxXM-00000009Vl1-3y8D
	for ath11k@lists.infradead.org;
	Tue, 08 Dec 2026 15:55:37 +0000
Received: from localhost.localdomain (unknown [121.15.210.154])
	by smtp.qiye.163.com (Hmail) with ESMTP id 702ddf04f;
	Tue, 8 Dec 2026 23:55:24 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH 1/3] wifi: ath11k: check parse->ev before dereferencing in fw stats parser
Date: Tue,  8 Dec 2026 23:55:21 +0800
Message-ID: <20261208155523.34570-2-hujt25@mail2.sysu.edu.cn>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208155523.34570-1-hujt25@mail2.sysu.edu.cn>
References: <20261208155523.34570-1-hujt25@mail2.sysu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2565de79c03a1kunma333471f7764
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaHUJLVkIYQ0hPQ05MSBgYGVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKSUpVSk5VSUpLVUpOT1lXWRYaDxIVHRRZQVlLVUtVS1VLWQ
	Y+
DKIM-Signature: a=rsa-sha256;
	b=RV7btyR/CFj0O0ofCK5XciEUSkG1JoGUScCD7fTlsZ1/XzjW1qKNtwFaH6Vo7m+w9pWFCSXq/8eGfGBxNHVi2ET2ZFsRaxVspUUDGeHfEAZAufQC/1AjyIhOdahqYLA6AzB16xkgsafZjLnEpJjcCB4ueKRqeed13MwnlQA+zq8=; s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1;
	bh=0cYJfberiNbULASgSw+mfwC1HBIKTpib2tbym2730r0=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_075530_244075_65C9689A 
X-CRM114-Status: UNSURE (   7.62  )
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

ath11k_wmi_tlv_fw_stats_parse() processes WMI_UPDATE_STATS_EVENTID TLVs
in arrival order and only assigns parse->ev when WMI_TAG_STATS_EVENT is
encountered. Unlike ath11k_wmi_tlv_fw_stats_data_parse(), the
WMI_TAG_PER_CHAIN_RSSI_STATS handler unconditionally dereferences
parse->ev->stats_id without checking parse->ev for NULL. If firmware
sends WMI_TAG_PER_CHAIN_RSSI_STATS before (or without)
WMI_TAG_STATS_EVENT, the driver hits a NULL pointer dereference in
softirq context.

In addition, WMI_TAG_RSSI_STATS has no minimum length policy in
wmi_tlv_policies[], so ath11k_wmi_tlv_rssi_chain_parse() should also
verify ev and len >= sizeof(*stats_rssi).

Return -EPROTO when parse->ev is NULL or when WMI_TAG_RSSI_STATS is
truncated.

Fixes: b488c766442f ("ath11k: report rssi of each chain to mac80211 for QCA6390/WCN6855")
Cc: stable@vger.kernel.org
Signed-off-by: Juntao Hu <hujt25@mail2.sysu.edu.cn>
---
 drivers/net/wireless/ath/ath11k/wmi.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/wmi.c b/drivers/net/wireless/ath/ath11k/wmi.c
index 08fd679..431f0d9 100644
--- a/drivers/net/wireless/ath/ath11k/wmi.c
+++ b/drivers/net/wireless/ath/ath11k/wmi.c
@@ -6628,6 +6628,9 @@ static int ath11k_wmi_tlv_rssi_chain_parse(struct ath11k_base *ab,
 	if (tag != WMI_TAG_RSSI_STATS)
 		return -EPROTO;
 
+	if (!ev || len < sizeof(*stats_rssi))
+		return -EPROTO;
+
 	rcu_read_lock();
 
 	ar = ath11k_mac_get_ar_by_pdev_id(ab, ev->pdev_id);
@@ -6814,6 +6817,9 @@ static int ath11k_wmi_tlv_fw_stats_parse(struct ath11k_base *ab,
 		ret = ath11k_wmi_tlv_fw_stats_data_parse(ab, parse, ptr, len);
 		break;
 	case WMI_TAG_PER_CHAIN_RSSI_STATS:
+		if (!parse->ev)
+			return -EPROTO;
+
 		parse->rssi = (struct wmi_per_chain_rssi_stats *)ptr;
 
 		if (parse->ev->stats_id & WMI_REQUEST_RSSI_PER_CHAIN_STAT)
-- 
2.34.1


