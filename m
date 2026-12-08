Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D845606A339
	for <ath11k@archiver.kernel.org>; Tue,  8 Dec 2026 15:55:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=P/5cDbJm;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=TBfdS4jQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vlIQNoQ/V1d0mxFVI/wAImzlRSUVLaFx332gcKD2fmk=; b=P/5cDbJmOmD/1e
	VNeVawQPooC/e3wjsln2SZfB/9d3HSUNhwsDD1hqITSYx0HQdfKjG+SelCMDLiejcscxxjVZYtXSl
	UxbcCDG5LGqkQ1Z5fIFHpfnlDlYL58WOicOmPT83YgALu0iiDB31Q2MR0WpAbPLCrEyRUdBtZxfht
	ZB21LWmZtw2LxdEAUqWSmKkpH6ka31V8zFqA08Kgh1q7oeihZN32DSliuoflyAUM8PwqUQkOZzVNo
	/HU/H5C2EmKEzGT3NxAg+V+EEEpgGEYbA2y+rmplUSatoCykN2dfvAA3qbNJGaCn4MdOZxyIylmHu
	3bAoEOKEgg06yq/W3ifQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxXa-00000009Vst-06q5;
	Tue, 08 Dec 2026 15:55:42 +0000
Received: from mail-m49198.qiye.163.com ([45.254.49.198])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxXO-00000009Vl2-0M5n
	for ath11k@lists.infradead.org;
	Tue, 08 Dec 2026 15:55:38 +0000
Received: from localhost.localdomain (unknown [121.15.210.154])
	by smtp.qiye.163.com (Hmail) with ESMTP id 702ddf06a;
	Tue, 8 Dec 2026 23:55:25 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH 2/3] wifi: ath11k: check ar for NULL in ath11k_wmi_tlv_fw_stats_data_parse()
Date: Tue,  8 Dec 2026 23:55:22 +0800
Message-ID: <20261208155523.34570-3-hujt25@mail2.sysu.edu.cn>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208155523.34570-1-hujt25@mail2.sysu.edu.cn>
References: <20261208155523.34570-1-hujt25@mail2.sysu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2565deb0603a1kunma333471f7767
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCTUJNVktPS0oaH0pPGUhNQlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKSUpVSk5VSUpLVUpOT1lXWRYaDxIVHRRZQVlLVUtVS1VLWQ
	Y+
DKIM-Signature: a=rsa-sha256;
	b=TBfdS4jQDdLzOXouCx6ur/L8Y8ecWZMoYKE/xd9Ova/70WdcTaI9/YDktXavTUPRfgKpPIrhqUK9+Ym0GhX4OJIISO/Xe7QE8oiaE/g2s2sEJTQLU8C74YqI6OqinGTqCtmE2tU5m4CpzECm6HK72EBH9oiBW5ql3d3EM3gr/dI=; s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1;
	bh=vlIQNoQ/V1d0mxFVI/wAImzlRSUVLaFx332gcKD2fmk=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_075530_341429_42947C29 
X-CRM114-Status: UNSURE (   8.43  )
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

ath11k_wmi_tlv_fw_stats_data_parse() looks up ar via
ath11k_mac_get_ar_by_pdev_id(ab, ev->pdev_id) and passes it directly to
ath11k_mac_get_arvif(ar, src->vdev_id) in the vdev stats loop without
checking whether ar is NULL.

If a WMI_UPDATE_STATS_EVENTID arrives with an invalid pdev_id or before
the pdev is active (for example on single_pdev_only targets before
pdevs_active[0] is published), ath11k_mac_get_ar_by_pdev_id() returns
NULL and ath11k_mac_get_arvif() dereferences ar->hw in softirq context,
causing a kernel panic.

Check ar for NULL right after lookup and exit via the RCU unlock path,
consistent with ath11k_update_stats_event() and other WMI event
handlers.

Fixes: c3b39553fc77 ("ath11k: add signal report to mac80211 for QCA6390 and WCN6855")
Cc: stable@vger.kernel.org
Signed-off-by: Juntao Hu <hujt25@mail2.sysu.edu.cn>
---
 drivers/net/wireless/ath/ath11k/wmi.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/wmi.c b/drivers/net/wireless/ath/ath11k/wmi.c
index 431f0d9..710431e 100644
--- a/drivers/net/wireless/ath/ath11k/wmi.c
+++ b/drivers/net/wireless/ath/ath11k/wmi.c
@@ -6706,6 +6706,12 @@ static int ath11k_wmi_tlv_fw_stats_data_parse(struct ath11k_base *ab,
 	rcu_read_lock();
 
 	ar = ath11k_mac_get_ar_by_pdev_id(ab, ev->pdev_id);
+	if (!ar) {
+		ath11k_warn(ab, "failed to get ar for pdev_id %d\n",
+			    ev->pdev_id);
+		ret = -EPROTO;
+		goto exit;
+	}
 
 	for (i = 0; i < ev->num_pdev_stats; i++) {
 		const struct wmi_pdev_stats *src;
-- 
2.34.1


