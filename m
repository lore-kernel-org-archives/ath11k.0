Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77D09606A332
	for <ath11k@archiver.kernel.org>; Mon,  7 Dec 2026 03:02:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4n8NsKHv;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Dk83sy0e
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=a3Qi0Qyk6+LJ12doM4snBnb/QA5ChPiaWX5/KO7h5BM=; b=4n8NsKHvmwn3NY
	3gVN1gk165Iu9pxrU1CEF+JgwtxqAKV8Vw/C+YKGjV/MJI82VNiGN0BW72jl9++n1paL3NuqknL1Z
	+LjtQfDkgYmPlr6Mp+DLHWMK9lKavmexdinoUuaTWeYJW+hx71ayo1dKoHzgXrRd+ON03iZG0zWlO
	QZLCKLHklltT9p7TosB5vjZXFt6dIwNT1w2DOF4XnZbHwCGgwuUTr+3CkcLGWnDkSiu7lcGZDVj1w
	Xsv9svCmwbzil1EH+ujxlFjtFKq1zK9dINC6fhtYFAJmtpMA1mnznyD3gxODqLO7BFi0uKkwBa5ne
	Y6FjQ2EC718hDLabCGJg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaOzs-00000004UpY-0TyJ;
	Mon, 07 Dec 2026 03:02:36 +0000
Received: from mail-ej1-x62d.google.com ([2a00:1450:4864:20::62d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaOzn-00000004Ugl-2oDh
	for ath11k@lists.infradead.org;
	Mon, 07 Dec 2026 03:02:33 +0000
Received: by mail-ej1-x62d.google.com with SMTP id a640c23a62f3a-c505b2e1cb9so397144866b.2
        for <ath11k@lists.infradead.org>; Sun, 06 Dec 2026 19:02:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796612548; x=1797217348; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a3Qi0Qyk6+LJ12doM4snBnb/QA5ChPiaWX5/KO7h5BM=;
        b=Dk83sy0elNAFb2VF3o5UHMZa01fHZXBIGEuNoB5DLFlrM49Iu1yz6NiqZYiVUmiUIU
         Mx4FKP7len6y0ZdzzOtUQKQULlKc4kKiOE+Rk0M+FYxXwtKPPxlN3BgvP+Q/a/Czr8PA
         bCJXpeZn7kmHNonU2FfGT+E6/u2AHW7o9e5ktxM8Uu+Ml9y5Jnm7K6OdNEEc3RKI0nxG
         5I3ngK5oj22fYz0C/P20aH8u59Us6rCfYwhBSPUDUqO1TRARUF1LtRe2pybCYzIZdGJD
         ZjCXgg405wxyDDzZoqRjKRFModcwlAQx8yC6yX04sA/B1SZyr+h3TnlRiMdTLtMG72iY
         KUxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612548; x=1797217348;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a3Qi0Qyk6+LJ12doM4snBnb/QA5ChPiaWX5/KO7h5BM=;
        b=p2zH7TuGWMYceK9vARoI4ZzTPWp+MBkDcbmiVItzddjjNsgbY4jEOmAlrZoIXSe71A
         iQbOj0KcIBmTAhLQUvjzIIDoFBVPorXKMX8/CKTzcqKVJBLz1HmT1GtRSiy3FoMGVh9J
         iQwP3ORzWssdiUQ37q3KEdRR+sjlCk7Fcuu9AW946XUtLzWaPXPH1lbYmsuWCmnjGZs/
         1gODRDv7tZXJJcKLEOchZJQyuBfgGlXkaaWLcWWOBeemd7Ep3BdWk1TR9POie2HAnfu+
         9hRylBs5ubXGaOOSqvrgAyMT1Uwto0yCcIgVYaJrgB5ZMlnDiP+9anPAP4W9+kACsmB+
         RN2A==
X-Forwarded-Encrypted: i=1; AL+hErFpNEReFENTuJGrtO7OQ67nnTEs+mbIviionIrEfTNIQUCE++M6Va+EBH8epTXjcxxD7zmWJio=@lists.infradead.org
X-Gm-Message-State: APuU4Z9ej31AzUA4QW/Il6xu9geMGpN8F0nBV4mxj8+XAylWd6M49gAN
	N4lMvpvEY9NBw6YsF7/NTX866xWnWufkuZlH/3se2lkrbKSSdgNI/XswNVkpWLHsDQ==
X-Gm-Gg: AZFdTZeKuwmuiv35Of02ZYb1yNzZtGgP3DeN4W178kT/X4SeTkxcjN1arrT0niVObQw
	9NgqoyRM3/fF6Ww0IsXDmcFCFZicDBjlKqU8qT2PigmOc5BOhvJbMvV//TbklKfperSNYQ/FAFE
	LZCHDZ7dI5u8ZaE+yjSdXBayiHikmjH9CDuhJlbA2ExDzm77+4UFjS8VQS/go9zincyvP3AWV0e
	hLeITePbx1otb9q3VyGAL8IZzuaXiHdBwBc0czrJqrFGWSW6Ykqr6dpf5ruVk0L5s4CJ2ATpJhz
	annvgtFnCMWXbXyVaOnko4xmgiFwfF5To4j1J99RlWwZwy79irW55Qfr1+Jbcstp3XuKAur+kOl
	U6T+8EZXi+KrBlFLyboNrm51tVY/azYdXyDniyiY3vrPPiCljbupmZps2bEWfyaBPujBz2LNmJg
	A2MOUNba3wJlNCwkxu31zNBKu6tZ5Ur+q2Yk4kslF6psgdZaC+waCiouOtBmtsYtAnxIQFybsV+
	FqDaYy7qDBRO8SBxE4a+ZKjDmW93dSi7Gb32saWEpj/Lm0zEO4Q/DKq3uRRDrQawBbB3Y9pxJtK
	oAIXQ6g2uD29yQvoOzWZn4l9VMINCWWVyqOpP3zHmnL5dhgRgVeGQ4kVNcA8A/UU6KFZ+GjRtKQ
	+7HuynGlqwpWLRHvo/pL205cjk7r/zhi+Fb9jmBjdox9MzCLTQrIM6JXY0uwccd+sZZ5IPfUrjC
	uUhv8jwD/0+LDyXYaDMYTs57rUALd3wQatBYp9/q1Kxr55q/1NXWZczbEcbu2qZ2EhsK8SWdbNx
	G0wJDqeWFkJvXcsSn0xyi+luh6j2j3rdFOLuyuKR8RZ3DHaMKmurK8X85IoP3Z33FkO2mqk1j52
	t2l+JtNS7Z6qgNJtrP22b4U8933NL1a6
X-Received: by 2002:a17:907:9618:b0:c2e:40a0:7978 with SMTP id a640c23a62f3a-c52621da5admr515899366b.9.1796612548298;
        Sun, 06 Dec 2026 19:02:28 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.220.22])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b64bf15sm386684666b.75.2026.12.06.19.02.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:02:27 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Jose Ignacio Tornos Martinez <jtornosm@redhat.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Felix Fietkau <nbd@nbd.name>,
	rameshkumar.sundaram@oss.qualcomm.com,
	vasanthakumar.thiagarajan@oss.qualcomm.com,
	miaoqing.pan@oss.qualcomm.com,
	mr.nuke.me@gmail.com,
	rosenp@gmail.com,
	yaojiale02@163.com
Subject: [PATCH ath-next v3 7/9] wifi: ath11k: take TCP batches as long as GRO builds them
Date: Mon,  7 Dec 2026 04:02:11 +0100
Message-ID: <20261207030213.849855-8-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207030213.849855-1-julius@bairaktaris.de>
References: <20261207030213.849855-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_190231_839057_E5D9490F 
X-CRM114-Status: GOOD (  12.08  )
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

The netdevs offer ATH11K_DP_TX_TSO_MAX_SEGS (16) as their gso_max_segs,
but a bridge or router hands them what GRO built on the ingress port: up
to 64 KB (the default gro_max_size), and for a frame list up to 64
segments, where tcp_gro_receive() ends it. At an MSS of 1448 that is 45
segments. gso_features_check() clears the GSO features of every frame
with more segments than gso_max_segs, so validate_xmit_skb() cut each
such batch into one frame per segment before mac80211, and forwarded TCP
downlink reached the TCL one segment at a time under load, when GRO
batches are longest.

The 16 is no limit of the TCL: each segment of a batch is a ring entry and
an MSDU extension descriptor of its own, and a ring has 2048 descriptors.
Raise the bound to 64. The transmit loop then takes a frame while 64 of
the 512 TCL ring entries are free, and a batch keeps 256 bytes of ids and
descriptor slots on the stack. A batch whose airtime does not fit the
estimate is still cut by mac80211 before it is queued.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v3: no change.

v2: no change.

 drivers/net/wireless/ath/ath11k/dp.h | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp.h b/drivers/net/wireless/ath/ath11k/dp.h
index a923ba792e4b3..1bdf2f564dac8 100644
--- a/drivers/net/wireless/ath/ath11k/dp.h
+++ b/drivers/net/wireless/ath/ath11k/dp.h
@@ -81,10 +81,13 @@ struct dp_rxdma_ring {
 #define ATH11K_TX_COMPL_NEXT(x)	(((x) + 1) % DP_TX_COMP_RING_SIZE)
 
 /*
- * The most segments of a TCP batch the TCL takes whole, and the payload
- * pieces of one segment past the headers
+ * The most segments of a TCP batch the TCL takes whole: each segment is a
+ * ring entry and an extension descriptor of its own, so the bound is what the
+ * stack builds, the 64 segments at which TCP GRO ends a frame list aggregate
+ * and more than the 64 KB of any other GRO aggregate hold at an MSS of 1024
+ * or more.
  */
-#define ATH11K_DP_TX_TSO_MAX_SEGS	16
+#define ATH11K_DP_TX_TSO_MAX_SEGS	64
 #define ATH11K_DP_TX_NO_EXT		0xffff
 
 struct ath11k_dp_tx_ext_map {
-- 
2.53.0


