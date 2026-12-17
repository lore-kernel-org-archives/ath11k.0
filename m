Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B4DC606A31D
	for <ath11k@archiver.kernel.org>; Thu, 17 Dec 2026 10:41:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xfJn4rLJ;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WVmta4D/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=AKczfqLwMXpEElcbl5H8jnDsaHBefT5je+/jPBoOdO8=; b=xfJn4rLJfnKmrs9cMDNT+OqZt8
	DDoQg2qW7JY5c+3FhEA5cp48iXaOctCisVn4cPvwZrsJmZIZrs16oHhGx1h6XEuWryL2ANlYd6nc1
	1z6e0rHRSEgK7LSFO+pLvTGQc/cEX1zP2fVC02dMVx5wKurxDJ5vk64Cor1SZnU7Mz1nmZnwPvmvm
	emw4OwC17rBESChziFvlynkGn/EhWfXyByvxBqtIKwolkNid66KADnvhPPWRLRvXTGi/gGU0AikQk
	T5LKnuaA98gt2DdEF9JS4osXoZzj6aJRU3IM4BOB97Anhtwt8kuY763eZA4odHOxO6BBcnSpV9od2
	+YgAAE3Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8vP-0000000GRiP-0nyh;
	Thu, 17 Dec 2026 10:41:27 +0000
Received: from out-111.mta0.migadu.com ([2001:41d0:1004:224b::6f] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8vL-0000000GRgt-0L6B
	for ath11k@lists.infradead.org;
	Thu, 17 Dec 2026 10:41:25 +0000
X-Envelope-To: ath11k@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=T1ttzqe3v5sTnhErhoqCRLkfS+zvbXjz0vX32YiDb2A=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797504077; v=1; x=1798108877;
 b=WVmta4D/TcS7TrLvCif0AtYi9hWZA9OikkGKW5ARaxD1MGdDGkWc0sfKZAzEhrD+QyTIXORi
 ffBZYbKf79tYgRgQNnRso4bvqxsIzNoY72o5GXNSi3bSUOxnA0lSNNmAP6RCq87nyjmKA/PBVWg
 kVgFigPv2O0piig5dHFpVgTg=
X-Envelope-To: ath11k@lists.infradead.org
Received: by mta10.migadu.com with ESMTPS id b074d22d317d039e;
	Thu, 17 Dec 2026 10:41:17 +0000
X-Mizu-Trace-ID: b074d22d317d039e
X-Migadu-Flow: FLOW_OUT
From: Andrea Cervesato <andrea.cervesato@linux.dev>
Date: Thu, 17 Dec 2026 11:41:16 +0100
Subject: [PATCH] wifi: ath11k: fix status_code debug print
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-ath11k_debug_status_code-v1-1-1e89b5bf7eef@linux.dev>
X-B4-Tracking: v=1; b=H4sIAEu8I2sC/yXMTQqDMBBA4avIrBtwghroVUoJ+Rl1LGjJJCKId
 2/aLr/FeycIJSaBe3NCop2Ft7UCbw2E2a0TKY7VoFs9oEajXJ4RXzaSL5OV7HIRG7ZIqjdDG/v
 OeMQANX8nGvn4rR/Pv6X4hUL+/uC6PmngLfN8AAAA
X-Change-ID: 20261217-ath11k_debug_status_code-5760d547b11c
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org, 
 Andrea Cervesato <andrea.cervesato@linux.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797504077; l=2552;
 i=andrea.cervesato@linux.dev; s=20251210; h=from:subject:message-id;
 bh=T1ttzqe3v5sTnhErhoqCRLkfS+zvbXjz0vX32YiDb2A=;
 b=bYYqcDjZMH2by8+mWVoUUMVEKUNZlM4fOxS/MqW9lNj0kK0TQadVOZXsDYHsxsB/lwV6anPZ/
 h0XZvhsZJPrCF+LmNoz39nmExIHAxH+OxI88cgGeaaTHrvg5Oumk9le
X-Developer-Key: i=andrea.cervesato@linux.dev; a=ed25519;
 pk=zKY+6GCauOiuHNZ//d8PQ/UL4jFCTKbXrzXAOQSLevI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_024123_455345_946C8032 
X-CRM114-Status: UNSURE (   7.40  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The WMI debug print status code is emitted before reg_info->status_code
is assigned from the event.  Since reg_info is zero allocated, this always
logs "status_code REG_SET_CC_STATUS_PASS", hiding the actual reason when
firmware rejects the country setting.

Move the debug print status code after the assignment.

Signed-off-by: Andrea Cervesato <andrea.cervesato@linux.dev>
---
This bug has been found during a debugging session on the following failure:

	ath11k_pci 0000:02:00.0: wmi status_code REG_SET_CC_STATUS_PASS
	ath11k_pci 0000:02:00.0: Failed to set the requested Country regulatory setting
	ath11k_pci 0000:02:00.0: failed to process regulatory info -22

Since status_code is always zero, REG_SET_CC_STATUS_PASS is shown by
default all the times.
---
 drivers/net/wireless/ath/ath11k/wmi.c | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/wmi.c b/drivers/net/wireless/ath/ath11k/wmi.c
index 08fd6795ed9e..f4e0531422b9 100644
--- a/drivers/net/wireless/ath/ath11k/wmi.c
+++ b/drivers/net/wireless/ath/ath11k/wmi.c
@@ -5337,13 +5337,12 @@ static int ath11k_pull_reg_chan_list_update_ev(struct ath11k_base *ab,
 	reg_info->ctry_code = chan_list_event_hdr->country_id;
 	reg_info->reg_dmn_pair = chan_list_event_hdr->domain_code;
 
-	ath11k_dbg(ab, ATH11K_DBG_WMI,
-		   "status_code %s",
-		   ath11k_cc_status_to_str(reg_info->status_code));
-
 	reg_info->status_code =
 		ath11k_wmi_cc_setting_code_to_reg(chan_list_event_hdr->status_code);
 
+	ath11k_dbg(ab, ATH11K_DBG_WMI, "status_code %s",
+		   ath11k_cc_status_to_str(reg_info->status_code));
+
 	reg_info->is_ext_reg_event = false;
 
 	reg_info->min_bw_2ghz = chan_list_event_hdr->min_bw_2ghz;
@@ -5581,13 +5580,12 @@ static int ath11k_pull_reg_chan_list_ext_update_ev(struct ath11k_base *ab,
 	reg_info->ctry_code = ev->country_id;
 	reg_info->reg_dmn_pair = ev->domain_code;
 
-	ath11k_dbg(ab, ATH11K_DBG_WMI,
-		   "status_code %s",
-		   ath11k_cc_status_to_str(reg_info->status_code));
-
 	reg_info->status_code =
 		ath11k_wmi_cc_setting_code_to_reg(ev->status_code);
 
+	ath11k_dbg(ab, ATH11K_DBG_WMI, "status_code %s",
+		   ath11k_cc_status_to_str(reg_info->status_code));
+
 	reg_info->is_ext_reg_event = true;
 
 	reg_info->min_bw_2ghz = ev->min_bw_2ghz;

---
base-commit: d74658b96e25068f71203c4be3d2c2c827f8b10c
change-id: 20261217-ath11k_debug_status_code-5760d547b11c

Best regards,
--  
Andrea Cervesato <andrea.cervesato@linux.dev>


