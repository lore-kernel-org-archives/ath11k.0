Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 854B8606A327
	for <ath11k@archiver.kernel.org>; Wed,  9 Dec 2026 19:33:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oiTsLbb6;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=UhGf0aJK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xBCKiV+rsA5Ed2+EqjaKv38rhSl37gfEF6PbJDaMSy4=; b=oiTsLbb6DnLH/L
	bEDmtu09zA1in5lFmfytGOc+rS5+0Q+/1B9hb0N1Elm0bD2gjCZqJLCK4yugcS3BxMsnUwE+0QTAZ
	FI6TMmmAJkFIpdD2yOnT2pL1/yYmlAuW7k80iaTQn+8BTLKD8iPkMpb9+DaUGjFut2P04tBZAZ9SC
	PHyXqZT+xoD8IYJ/5Xhedh2CQfrv30f1n3UsncPdriJfav0QbFdvpMS5gir6Q8HE93Od7Q8IT1nl5
	q70pK8Z1Ru4yXSqrFWWyVugV4yxK1Esc0lXKTNfgSiIYbDDRNwV+pgdF1GDeS6zjA8vZoHkJIgbJI
	KX/+SKDv69e3cHWXeDvA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNPW-0000000D9cm-35Ba;
	Wed, 09 Dec 2026 19:33:06 +0000
Received: from mail-m49197.qiye.163.com ([45.254.49.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNPU-0000000D9aS-0AOi
	for ath11k@lists.infradead.org;
	Wed, 09 Dec 2026 19:33:06 +0000
Received: from localhost.localdomain (unknown [121.15.210.154])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7057b641e;
	Thu, 10 Dec 2026 03:28:00 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH 1/2] wifi: ath11k: validate regulatory rule counts and buffer length in v1 event
Date: Thu, 10 Dec 2026 03:27:57 +0800
Message-ID: <20261209192758.65749-2-hujt25@mail2.sysu.edu.cn>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261209192758.65749-1-hujt25@mail2.sysu.edu.cn>
References: <20261209192758.65749-1-hujt25@mail2.sysu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa25c46e69e03a1kunmcdcb032a5aa4d
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDHh0ZVhkfTUNPT0IaT04ZQlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKSUpVSk5VSUpLVUpOT1lXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=UhGf0aJKmk2UU4dZ9QGcF8jQrx0rZ4rzx0Co22PfmcX4OZ3X3axwfKYS225gLEQLxHke9sj6Mii32/IYBBc/iD8s7p8UDszSjPWolXS8+geNt0PbsWn4cQlCtZGzc+Pwa1kJHeYXnUCAJ6eEMDI7wAM4nozMh47RFuCoZzKBuR0=; s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1;
	bh=xBCKiV+rsA5Ed2+EqjaKv38rhSl37gfEF6PbJDaMSy4=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_113304_274163_71F0508C 
X-CRM114-Status: UNSURE (   9.27  )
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

ath11k_pull_reg_chan_list_update_ev() reads num_2ghz_reg_rules and
num_5ghz_reg_rules from the firmware WMI_REG_CHAN_LIST_CC_EVENTID header
and passes them directly to create_reg_rules_from_wmi() without validating
against MAX_REG_RULES (unlike ath11k_pull_reg_chan_list_ext_update_ev())
or verifying that the trailing regulatory rule array fits inside the
received skb.

If firmware supplies rule counts larger than MAX_REG_RULES or larger than
the remaining skb payload, create_reg_rules_from_wmi() reads past the end
of the WMI event buffer in softirq context, triggering a KASAN
slab-use-after-free / out-of-bounds read. Additionally, adding two
unchecked u32 counts before validation can overflow 32-bit arithmetic.

Validate num_2ghz_reg_rules and num_5ghz_reg_rules against MAX_REG_RULES
before summing them, and verify that the skb contains enough trailing
bytes for the header, array TLV header, and all declared regulatory rules.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Cc: stable@vger.kernel.org
Signed-off-by: Juntao Hu <hujt25@mail2.sysu.edu.cn>
---
 drivers/net/wireless/ath/ath11k/wmi.c | 27 ++++++++++++++++++++++++---
 1 file changed, 24 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/wmi.c b/drivers/net/wireless/ath/ath11k/wmi.c
index 08fd679..a8eaddb 100644
--- a/drivers/net/wireless/ath/ath11k/wmi.c
+++ b/drivers/net/wireless/ath/ath11k/wmi.c
@@ -5319,15 +5319,27 @@ static int ath11k_pull_reg_chan_list_update_ev(struct ath11k_base *ab,
 		return -EPROTO;
 	}
 
-	reg_info->num_2ghz_reg_rules = chan_list_event_hdr->num_2ghz_reg_rules;
-	reg_info->num_5ghz_reg_rules = chan_list_event_hdr->num_5ghz_reg_rules;
+	num_2ghz_reg_rules = chan_list_event_hdr->num_2ghz_reg_rules;
+	num_5ghz_reg_rules = chan_list_event_hdr->num_5ghz_reg_rules;
 
-	if (!(reg_info->num_2ghz_reg_rules + reg_info->num_5ghz_reg_rules)) {
+	if (num_2ghz_reg_rules > MAX_REG_RULES ||
+	    num_5ghz_reg_rules > MAX_REG_RULES) {
+		ath11k_warn(ab,
+			    "Num reg rules for 2.4 GHz/5 GHz exceeds max limit (num_2ghz_reg_rules: %u num_5ghz_reg_rules: %u max_rules: %d)\n",
+			    num_2ghz_reg_rules, num_5ghz_reg_rules, MAX_REG_RULES);
+		kfree(tb);
+		return -EINVAL;
+	}
+
+	if (!(num_2ghz_reg_rules + num_5ghz_reg_rules)) {
 		ath11k_warn(ab, "No regulatory rules available in the event info\n");
 		kfree(tb);
 		return -EINVAL;
 	}
 
+	reg_info->num_2ghz_reg_rules = num_2ghz_reg_rules;
+	reg_info->num_5ghz_reg_rules = num_5ghz_reg_rules;
+
 	memcpy(reg_info->alpha2, &chan_list_event_hdr->alpha2,
 	       REG_ALPHA2_LEN);
 	reg_info->dfs_region = chan_list_event_hdr->dfs_region;
@@ -5364,6 +5376,15 @@ static int ath11k_pull_reg_chan_list_update_ev(struct ath11k_base *ab,
 		   "num_2ghz_reg_rules %d num_5ghz_reg_rules %d",
 		   num_2ghz_reg_rules, num_5ghz_reg_rules);
 
+	if ((size_t)(skb_tail_pointer(skb) - (u8 *)chan_list_event_hdr) <
+	    sizeof(*chan_list_event_hdr) + sizeof(struct wmi_tlv) +
+	    (size_t)(num_2ghz_reg_rules + num_5ghz_reg_rules) *
+	    sizeof(*wmi_reg_rule)) {
+		ath11k_warn(ab, "Insufficient payload for regulatory rules\n");
+		kfree(tb);
+		return -EINVAL;
+	}
+
 	wmi_reg_rule =
 		(struct wmi_regulatory_rule_struct *)((u8 *)chan_list_event_hdr
 						+ sizeof(*chan_list_event_hdr)
-- 
2.34.1


