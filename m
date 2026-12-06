Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 716E360A2617
	for <ath11k@archiver.kernel.org>; Sun,  6 Dec 2026 23:05:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LgXyZyPN;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=JhmvBMK7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=J/aIAgS+WAf5d7JnW809+Z2YcC2G8WNvQlgcS2UQJiM=; b=LgXyZyPNfokVY0
	7/vSLXJPtDBDEjasmX8TcrrbbGLXI1JghSwtBpBtc21mSGPiYH2S9vYN3xvw5VWeyK7CpIf3yUrhY
	UE3a9Sgx9Gv7mKQXOjZfHV3yIHP14EbZywNn7amYv5RTa4N1jeHzZ9ZIPTrZaiYLDPDHe1KzPCced
	ELeathoVIsT2TQTKhWi8W9KhKaTm9E5umnWgxEbmU1udDTbKjNQa/OvkZWgaTEVyJUBPTMRAIs5Mm
	JFA4QcmesfBJwoWWV48I+7aEfVEu92sccm2i6o0WqoDXejtKJkI28s0LlGiGoHaj8n05EueSpA1q3
	/YRiz5whPFbeXjUUaf2A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaLHw-00000004CKN-3Old;
	Sun, 06 Dec 2026 23:05:00 +0000
Received: from mail-ej1-x630.google.com ([2a00:1450:4864:20::630])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaLHs-00000004C4m-06ku
	for ath11k@lists.infradead.org;
	Sun, 06 Dec 2026 23:04:58 +0000
Received: by mail-ej1-x630.google.com with SMTP id a640c23a62f3a-c554097da5fso173880666b.0
        for <ath11k@lists.infradead.org>; Sun, 06 Dec 2026 15:04:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796598293; x=1797203093; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J/aIAgS+WAf5d7JnW809+Z2YcC2G8WNvQlgcS2UQJiM=;
        b=JhmvBMK7u9j04ZlMFri+V7MZJGG2K4qW8QmxRzqMoj696gkzQ2jInMS2BO/rsSkAPE
         prLVzEXWwC2mYiBNE3IZCjXa7x0t8mTXNr/xoOTeZbtj+lZMXDV18t9MgXc6ixLWIUWT
         btO0SjkjaQGS1YbMwGlllmjRjd+2ueA9wkngouthZJ4JqJdCCrBFVB5lxClsv58bEsYH
         3EfNIYLmKepnndhg7Ki/cf2fsKZEvXL3y85WdPGhNp/mKf5Uw7ZH1PhyqlsrGA8mV6L+
         eEalhzdZpmxkOYFw52E8xq3giALGkTDu+BhFTUPa5bKGAZFLp/euhxhGlJom2/mK13MR
         R75w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598293; x=1797203093;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J/aIAgS+WAf5d7JnW809+Z2YcC2G8WNvQlgcS2UQJiM=;
        b=hTCJt+5BXW7Vw3jYHgxs7DG/JZ92TrQgtyRW1XUpX7KVfgb/Gnz30NiyVy1K/XamN4
         crrPVCEnqSeHSEHcKvtLivwZo7CHEX4Ow3YbtbmyzVn7iv6/oIzFQcpDo2Tu44A4Bf8g
         6hqm+wP+DQXfxujkV7tD9r+smi56fQ3QsDqmn2x/cPY3JgUYVDGpWc80D7+DIDryAESo
         G+zRjCEDxOIv/g9uhTX3eyATp/4KfIBykqOuJXdrSTqEw0M9zhIj5y2eKC4S28NHNuOn
         //BwWezKruaFzXq4LeWX4qO6Ua1AVzm/MC/0TdhPOkuVY51gNH0NLGKiaMtBJMyqsOes
         Q3JA==
X-Gm-Message-State: APuU4Z+Jb4yi19aB8ob7cSrsZU40rk5JJB30FrzumJ8ZVlagnAdWpfH9
	6k9HlN9UuS5W1K3+f9RyT2gdTjYZTiTDZ3lqPhWsjzEn+UF4xjDiQFka+fc+7wPY4Q==
X-Gm-Gg: AZFdTZdGykmPViQoncgJU0Fb/TmrbdUJo5LL30MWWWJFu+Xe44LnxxU46AtufTszwXl
	iufCvfqasxKBufYXgo5LqdjyQnu/QIMjmagEEqD3/dCo9DScrmtdMEcKggvy7mOaEu1fxi/in82
	O4wIy+Q8kRkd8+8x3e5pX4uEuBnGymMgV8SXGDpZJCn59di7qv14DIxNwAo3A4ASkuFot/tFGhb
	93/fFzPb0aCwgRL+QdJF56WmssvOCRvEx3YO264eEej1CjZrVBTRfBC+KCZheQ+dKA2mzWqbCdW
	QcWTi2o5RGjS/CIOQFhSVNOMe6NUgOEGRF9GtnMVgegSXQWzPusZjMP4b/K4gBCe3w73Pxvg7TC
	g60l7Ndtx7/4ICHcpaW6ETryTkP4uspCKnGxdzwiaNbTISK0TjbW/eheMrDXzmkIO97TO6QLMZ+
	a8Jxh4AHoh5BQ/ysMJOvxvI4Yj325ux9FUwal1kBpuDrDHCHWChG8hz4UkvuLdc5WqMpSwKIf+6
	YA5fngxPGFijCi5njds36dgb61PxTH5d6kY0/7YzhX1uOXEuVM+Lyg/DOgKxqjCD7QIntP6x8ra
	rMoCdChRxUtF9sfHNRr2Wp5iEVJP+Zjx/dwCbUBlzMs+AQyLSCiAxW+jesqwZGvAxSy50aD4tcC
	fXz+kYwznxBOO5fTTNlNYwP7lH4FRMNdUWPkQGweBq3oDlU6LzmtW5wDXqs0Py0DnVnwUMZe9/o
	B+zGfPHbC5uknr+BgL2sPJVBMKAy6UwkwdZjE6ZcMgvp4hFc+RzJQ2UvJJhdn+U8Q/v7EuHWEkR
	l4JbQNZHB6JV5tdWjJhDY7t0b5IjpgkhoAuLotojwPTLehGJHF2jR+e/7SQEl/vwwgYLPo0lNOA
	Wrhx2S6KIxTC8JxTnMk533zh+diLO8rgq8qe7/iRu5k=
X-Received: by 2002:a17:906:eecb:b0:c26:1648:a062 with SMTP id a640c23a62f3a-c52622437dbmr515485166b.29.1796598293486;
        Sun, 06 Dec 2026 15:04:53 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b75fdsm379513966b.3.2026.12.06.15.04.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:04:52 -0800 (PST)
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
	Wen Gong <quic_wgong@quicinc.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Bhagavathi Perumal S <quic_bperumal@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>
Subject: [PATCH ath-next 09/13] wifi: ath11k: clear is_reset before a reset ends
Date: Mon,  7 Dec 2026 00:04:32 +0100
Message-ID: <20261206230436.620621-10-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206230436.620621-1-julius@bairaktaris.de>
References: <20261206230436.620621-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_150456_124378_5C51E2C5 
X-CRM114-Status: UNSURE (   9.16  )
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath11k_core_reset_done() ends a reset by decrementing reset_count and
completing reset_complete, and only then clears is_reset. A firmware
crash reported in between queues a reset that finds reset_count back at
zero, does not wait, and sets is_reset; the late store of the ending
reset then clears it again. The new reset runs with is_reset clear:
ath11k_mac_op_start() does not wait for its firmware in
ath11k_mac_wait_reconfigure(), and ath11k_core_restart() treats its
restart as one without a reset and never ends it.

Clear is_reset and fail_cont_count first, and order those stores before
the decrement with smp_mb__before_atomic(). The atomic_inc_return() in
ath11k_core_reset() is fully ordered, so a reset that sees the
decremented count also sees is_reset cleared, and its own store wins.

Fixes: 13da397f884d ("ath11k: add support for device recovery for QCA6390/WCN6855")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/core.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireless/ath/ath11k/core.c
index 03ac3cb098301..ed6763a0fe432 100644
--- a/drivers/net/wireless/ath/ath11k/core.c
+++ b/drivers/net/wireless/ath/ath11k/core.c
@@ -2573,10 +2573,17 @@ static int ath11k_core_post_reconfigure_recovery(struct ath11k_base *ab)
  */
 void ath11k_core_reset_done(struct ath11k_base *ab)
 {
-	atomic_dec(&ab->reset_count);
-	complete(&ab->reset_complete);
 	ab->is_reset = false;
 	atomic_set(&ab->fail_cont_count, 0);
+
+	/*
+	 * A reset that starts once reset_count is down sets is_reset; order
+	 * the stores above before it. Pairs with the atomic_inc_return() in
+	 * ath11k_core_reset().
+	 */
+	smp_mb__before_atomic();
+	atomic_dec(&ab->reset_count);
+	complete(&ab->reset_complete);
 	ath11k_dbg(ab, ATH11K_DBG_BOOT, "reset success\n");
 }
 
-- 
2.53.0


