Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25BD760A2636
	for <ath11k@archiver.kernel.org>; Tue,  8 Dec 2026 15:55:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QeQqJ271;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=o6M0vvQw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0XB6OzKsxScwFj73pcXoBOWrNaayYo4giYysGYfJRJ8=; b=QeQqJ271Y39ef0
	PqX+/zIamCdyFYDN7QCYTDjvIqrbYbbpkMCdmvjzL4EjUN6w4OXTm8Kmq5U5QoS4feVd9TM5zyFwG
	bnmDJals+1jH8mGTA6kYfmhAE5o2JXzHp6lITSnuEx+eSsvVdbH2TdoxQ3c4dT8JMtIy2/iJACnqB
	NhIcBmnqKqG55KInSHGsGH91fAjiOSey64dMd0/WPZfJGVPWoNyruDy9Hboxnweu2VSzvsjosFO8l
	h5LzRUAWJaHDB7CBK2Di2HP5SLb6Wr5taHGwx4wd7AOK+T9vzyc+VixUM+ULz7y5rjnjdSCMJskHF
	0iUa1vZTaLZD6GfpXE0g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxXV-00000009VnO-2b7Z;
	Tue, 08 Dec 2026 15:55:37 +0000
Received: from mail-m49197.qiye.163.com ([45.254.49.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxXM-00000009Vl3-3pkw
	for ath11k@lists.infradead.org;
	Tue, 08 Dec 2026 15:55:36 +0000
Received: from localhost.localdomain (unknown [121.15.210.154])
	by smtp.qiye.163.com (Hmail) with ESMTP id 702ddf0bf;
	Tue, 8 Dec 2026 23:55:26 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH 3/3] wifi: ath11k: check ar for NULL in ath11k_wmi_tlv_rssi_chain_parse()
Date: Tue,  8 Dec 2026 23:55:23 +0800
Message-ID: <20261208155523.34570-4-hujt25@mail2.sysu.edu.cn>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208155523.34570-1-hujt25@mail2.sysu.edu.cn>
References: <20261208155523.34570-1-hujt25@mail2.sysu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2565deeb603a1kunma333471f776b
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaSEtOVkNOTE8aTxhNThoaSFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKSUpVSk5VSUpLVUpOT1lXWRYaDxIVHRRZQVlLVUtVS1VLWQ
	Y+
DKIM-Signature: a=rsa-sha256;
	b=o6M0vvQwzwTfPWcNwhF3UyRlXgc4BUgMrP25UznT5gNf2fLmBCTsfA4TKZeMMMSetb0GbgLOjQW1QSqPZott/xmdRn9vqFPUmQYv3zYtbOBhGlrgQyVIYIo0dDs2SA7Exe+FoKI2OXZ5gMrgO+jthc2g8dcFTqTCvJP1T++zNLE=; s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1;
	bh=0XB6OzKsxScwFj73pcXoBOWrNaayYo4giYysGYfJRJ8=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_075530_242429_D0562465 
X-CRM114-Status: UNSURE (   7.66  )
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

ath11k_wmi_tlv_rssi_chain_parse() looks up ar via
ath11k_mac_get_ar_by_pdev_id(ab, ev->pdev_id) and passes it directly to
ath11k_mac_get_arvif(ar, stats_rssi->vdev_id) without checking whether
ar is NULL.

If a WMI_UPDATE_STATS_EVENTID containing per-chain RSSI TLVs arrives
with an invalid pdev_id or before the pdev is active,
ath11k_mac_get_ar_by_pdev_id() returns NULL and ath11k_mac_get_arvif()
dereferences ar->hw in softirq context, causing a kernel panic.

Check ar for NULL right after lookup and return -EPROTO via the exit
label so RCU read lock is released cleanly.

Fixes: b488c766442f ("ath11k: report rssi of each chain to mac80211 for QCA6390/WCN6855")
Cc: stable@vger.kernel.org
Signed-off-by: Juntao Hu <hujt25@mail2.sysu.edu.cn>
---
 drivers/net/wireless/ath/ath11k/wmi.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/wmi.c b/drivers/net/wireless/ath/ath11k/wmi.c
index 710431e..727cff3 100644
--- a/drivers/net/wireless/ath/ath11k/wmi.c
+++ b/drivers/net/wireless/ath/ath11k/wmi.c
@@ -6634,6 +6634,13 @@ static int ath11k_wmi_tlv_rssi_chain_parse(struct ath11k_base *ab,
 	rcu_read_lock();
 
 	ar = ath11k_mac_get_ar_by_pdev_id(ab, ev->pdev_id);
+	if (!ar) {
+		ath11k_warn(ab, "failed to get ar for pdev_id %d\n",
+			    ev->pdev_id);
+		ret = -EPROTO;
+		goto exit;
+	}
+
 	stats->stats_id = WMI_REQUEST_RSSI_PER_CHAIN_STAT;
 
 	ath11k_dbg(ab, ATH11K_DBG_WMI,
-- 
2.34.1


