Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D6C8606A32D
	for <ath11k@archiver.kernel.org>; Sat, 19 Dec 2026 06:00:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ynsOx4bE;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=oKFru007
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3hrc93SPuk4bdLgsytvzvgL4pFyyull2VH3BoaEnouc=; b=ynsOx4bE2JVc/J
	ap7u/DoIFZDwhmwllK0iKamQm5DDsoJRaZ480kDFGIR6y/Pgb29ANA7cd9ij55QfhutgmT+8XdDVz
	v7ZMD1gzqqIOIO7B7GXnG7r/R3x3QTRab0d99GCuUqcisjsdqXi/vGpEMg1Z5/npfrqWdpCAWRP4w
	74yp9LdNaBV8yOymEqXoOlp4iPwKVGJ/vpt3hWL4cH4oVhd2/LEhiraSoDPZRcuPOworwbp28/3YO
	0FGjBac5akP65fE5GXMzqeQ9U/r3LHi7XbeWf2wl/uVHXq4zjxYpRKg4Oc8be16VvDEqvMMNXEh/V
	zyVSNVvTgWPpOFKSiuoA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenV3-000000048t2-035A;
	Sat, 19 Dec 2026 06:00:57 +0000
Received: from mail-ej1-x62d.google.com ([2a00:1450:4864:20::62d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenUK-000000048KD-0fZC
	for ath11k@lists.infradead.org;
	Sat, 19 Dec 2026 06:00:20 +0000
Received: by mail-ej1-x62d.google.com with SMTP id a640c23a62f3a-c521de65d01so442534066b.1
        for <ath11k@lists.infradead.org>; Fri, 18 Dec 2026 22:00:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797660010; x=1798264810; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3hrc93SPuk4bdLgsytvzvgL4pFyyull2VH3BoaEnouc=;
        b=oKFru007MIcTYVhnng/4kyClBblQC1IpgSnVs3gTyOmg6F4s63/aw1xlrwmKrzYM8D
         jW/zodNKw+TeK2YD52/BbCsBateYKn/Xusb2HgxaMeSwyQESJe+mUP2fvffbfIo49NIE
         G7X7+JV1IHMcvu4plC3YogF4wFKZU5MrduSo2nWVxRugw/38wFd2y/JYTnHDfEGLDRDw
         ohSSq+gMSqjMIHjL+jBtTwEkX2JxRBWSO3EvIzIrvVoGRp+ZHgFq/s0SD8kS5YKnYEPx
         K21DjA6n+XYwpYIFDq3AyqzQEJYZiKenhdKT5SmrM4glr2jJHX79PM+nisH2CreTIrN5
         z9dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797660010; x=1798264810;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3hrc93SPuk4bdLgsytvzvgL4pFyyull2VH3BoaEnouc=;
        b=LSygoIwooOynMHztCew6PUuvefvtbtZledsxvoczK4tGAvvh0p+6jRQUhs5Mpwwlq2
         /zAyS3rnczQYRuGUPAdJoO0zPxTj65q077n4a2SaJmoz/iaSeGV046x4AVREG9x7Ie9s
         /VKbzCbLyLu8ZHZz5n60bZYSlP4DGnwe/L+OBJZTIaa4XmEKQsKH8+ga+/ZBku98lgWG
         ClfKJNw05pGLrhVgs38YotrNzLhFKD33zZxQdkAwY+ATWR4cJ/bbqG79Jyw60028v2vH
         q2InsSr/h+2KuAF4ve8BbkV+NAE/BnUHUEVaTsDrKAIPwzZo+8AWHZlSukYEAh2cZlJe
         TE/A==
X-Gm-Message-State: AB4q+uFkVzkGbYU70OXgmK0/XbQcnHUe2v0yRfflZuvr4X5iGZ7KUbKm
	ZPA5ZdhDL4wHxFi0jyIxf5BY4QLHrKFEavJ24ooIp+cmOkQSu6K3icPn9FebmBb1PQ==
X-Gm-Gg: AZFdTZf62fCFSTj9bhAFexYm5MOt/0nHWSdc+DpsKqwZ7LSy7Ry49NgcL3h3rl3VwQS
	9QX4CoI7ZKmwoQPIyAgT4ptRHbzNMD+d7+tzSgy4erPACMWnXIDAVcrk4RouoX+HKSAZyxkwX9j
	aFZFt2b5nTNZoZW3UFlBBFO0A1EgIqcI919rSSK2lTaoW/6Y32uVySxQ/AtmtSuf2bunBic0em6
	eVcXWZV8ly4LOOebXpXLSkWs4XLgurnjrVrzU8orOM8+ZWbf4fVSAFGi/T/0J6lq3KhPftHVJIo
	3uhTeHyaFBwJdDATjVMVetf9qIsy5OXmdNuGdPfvPBrTcPq/tpM7Iu5b1t97uPe6HaHB3JzRe0L
	SQOmqO2ugZrYXwSclBmD/0ONOmn56Rct6KkRJMUM6J38YzZDpJ5diQOmMhu8EkonX022rlBiwuh
	Wm/+nKTs30WCtMPaZbH8cTQGSzb30SJ84JGKwJZoXCHuvpSjdDvFQMKpoytRx8csezvZQy9FV4v
	qAVNTbEDpeVnQJs4vIRCjksRoHQcaIaJelGJz8xFQ0ULJBMfT/CmT4YaoKiyhK06xa0tan3+fgS
	uUiahlhoKq6BqAYPmGfiHv1oAQxVWifV4uGMtbVl0+JAu8ZUVBY5z/VuyMT9iwf16UUCEjywF5G
	Y9PHjFVBxYGZiYNv0sGhEs7HsndGeBOXfrKqe+Gzoqvj5Fu0IxDQBNioCDaOMgVSto4HuVKU89g
	ryKJcvEdrhIKMTIrtUurtd8L6ZghuLF3BiVeuRjP1WUK5kZv/8OJ/UXVNFbPXdrXJhwAfCW0cIe
	KQGxfWKIKFrX3bz/0TmeSPTas9KV8qF6mQTiJb3Elut4/oXJ4ltt38c8WkflzSnMibth3aNrRlo
	b6cIkYLjNeS/sAspyUFMecVHJOR669qEdg==
X-Received: by 2002:a17:907:7293:b0:c55:c7ee:93a2 with SMTP id a640c23a62f3a-c599c6835e0mr29065866b.24.1797660010203;
        Fri, 18 Dec 2026 22:00:10 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f72dsm19033866b.6.2026.12.18.22.00.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:00:09 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Florian Maurer <fmaurer@disroot.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	Muhammad Usama Anjum <usama.anjum@arm.com>,
	John Crispin <john@phrozen.org>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Rosen Penev <rosenp@gmail.com>,
	Jiale Yao <yaojiale02@163.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	lkp@intel.com,
	Harshitha Prem <harshitha.prem@oss.qualcomm.com>,
	Harsh Kumar Bijlani <harsh.bijlani@oss.qualcomm.com>,
	Ripan Deuri <quic_rdeuri@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Gaole Zhang <gaole.zhang@oss.qualcomm.com>,
	Govindaraj Saminathan <quic_gsamin@quicinc.com>
Subject: [PATCH ath-next v2 06/15] wifi: ath11k: power cycle on a reset once the first radio waits
Date: Sat, 19 Dec 2026 06:59:47 +0100
Message-ID: <20261219055956.3803827-7-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219055956.3803827-1-julius@bairaktaris.de>
References: <20261219055956.3803827-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_220018_837386_32ABEB91 
X-CRM114-Status: GOOD (  12.73  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath11k_core_reset() restarts mac80211 on every started radio and waits
up to ATH11K_RECOVER_START_TIMEOUT_HZ (20 s) for recovery_start before
it powers the device down and up. ath11k_mac_wait_reconfigure() counts
the radios that reach ath11k_mac_op_start() and completes recovery_start
only when the count reaches ab->num_radios; each radio then waits up to
ATH11K_RECONFIGURE_TIMEOUT_HZ (10 s) for the firmware to come back.

Each radio is its own ieee80211_hw, and ieee80211_restart_work() holds
the RTNL from before ieee80211_reconfig() calls drv_start(), so the
restart of the second radio waits for the first radio's op_start to
return. With two radios the count stays at 1: the first radio gives up
waiting after 10 s and reconfigures its interfaces and stations on the
firmware that has not been reset yet, while ath11k_core_reset() still
waits, and the power cycle comes 10 s later under the reconfigured
radio. With a radio that is not started, which never reaches op_start,
the count stays short in the same way.

Complete recovery_start from the first radio that waits in op_start:
the radios after it cannot reach op_start before it returns, and they
find reconfigure_complete done once the firmware is back.

Fixes: 38194f3a605e ("ath11k: add synchronization operation between reconfigure of mac80211 and ath11k_base")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: no change (was 5/13).

 drivers/net/wireless/ath/ath11k/core.c |  1 -
 drivers/net/wireless/ath/ath11k/core.h |  1 -
 drivers/net/wireless/ath/ath11k/mac.c  | 19 ++++++++-----------
 3 files changed, 8 insertions(+), 13 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireless/ath/ath11k/core.c
index b58dce1332449..ec9fa8a8188ff 100644
--- a/drivers/net/wireless/ath/ath11k/core.c
+++ b/drivers/net/wireless/ath/ath11k/core.c
@@ -2581,7 +2581,6 @@ static void ath11k_core_reset(struct work_struct *work)
 	ab->is_reset = true;
 	atomic_set(&ab->recovery_count, 0);
 	reinit_completion(&ab->recovery_start);
-	atomic_set(&ab->recovery_start_count, 0);
 
 	ath11k_coredump_collect(ab);
 	ath11k_core_pre_reconfigure_recovery(ab);
diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index a0d725923ef24..075880b907780 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -1023,7 +1023,6 @@ struct ath11k_base {
 	struct work_struct reset_work;
 	atomic_t reset_count;
 	atomic_t recovery_count;
-	atomic_t recovery_start_count;
 	bool is_reset;
 	struct completion reset_complete;
 	struct completion reconfigure_complete;
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 432abb6f5956f..8f721aceb18f8 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -6605,20 +6605,17 @@ static int ath11k_mac_config_mon_status_default(struct ath11k *ar, bool enable)
 
 static void ath11k_mac_wait_reconfigure(struct ath11k_base *ab)
 {
-	int recovery_start_count;
-
 	if (!ab->is_reset)
 		return;
 
-	recovery_start_count = atomic_inc_return(&ab->recovery_start_count);
-	ath11k_dbg(ab, ATH11K_DBG_MAC, "recovery start count %d\n", recovery_start_count);
-
-	if (recovery_start_count == ab->num_radios) {
-		complete(&ab->recovery_start);
-		ath11k_dbg(ab, ATH11K_DBG_MAC, "recovery started success\n");
-	}
-
-	ath11k_dbg(ab, ATH11K_DBG_MAC, "waiting reconfigure...\n");
+	/*
+	 * Each radio is restarted by an ieee80211_restart_work() that holds
+	 * the RTNL across ath11k_mac_op_start(), so the restart of the other
+	 * radios waits for this one to return: the first radio to get here
+	 * is all ath11k_core_reset() can wait for.
+	 */
+	complete(&ab->recovery_start);
+	ath11k_dbg(ab, ATH11K_DBG_MAC, "recovery started, waiting reconfigure...\n");
 
 	wait_for_completion_timeout(&ab->reconfigure_complete,
 				    ATH11K_RECONFIGURE_TIMEOUT_HZ);
-- 
2.53.0


