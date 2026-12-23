Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ED59606A31A
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 12:28:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ARRHfDmA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=SWlCPzrh;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=uToNcgoO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HcR7U+fSbBuSgD6XfzoXNKBDFduk9xCJXhgWmXiSiKo=; b=ARRHfDmA7wx2zM
	M8p/InC1Cc372GrGEpDq63qF4dusdx+UdWgsu7cdJRTS9WRKxg4537Pqlg4Zx7CFpHe37DixYzIvB
	XAsfRhHiSTVHhbBv2XhyllqD7SQT8R/+uVJDm0Tc/t0aRUsLQzMPjUK3KpwKni5NnO538TEM9rav1
	NkYW/esXvaz44nb8ZZe0otklJldzClW91H0p/lb64zjWfQn+KF89LzgVhONJEraaJ9MrG/RTdUrAj
	FoaxCq84YlwcTl79MQ3rQOYwOXnpbC2JQygbYZdRQrpNBMmBdM1UvpNFRE70Xn2CkIVADNQL/BET9
	33ywzhCMOUDibwFcL7CA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLSj-0000000DGDR-146B;
	Wed, 23 Dec 2026 12:28:57 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLSi-0000000DGCt-1bXX
	for ath11k@bombadil.infradead.org;
	Wed, 23 Dec 2026 12:28:56 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=HcR7U+fSbBuSgD6XfzoXNKBDFduk9xCJXhgWmXiSiKo=; b=SWlCPzrhJ2M2ojn8gPVdtp86k4
	VTMVY/9xgnEerRvbn2dIUleB9KQ7/LWzHM1HBheC/PYCijrz/HbevSoJihEpH94J6b+8cp4vRZ0x6
	exDt/FbCswaeNZhcwaGfhmX/6ZjkEkKSb4nfr+XZb8SBusiTnZWKybV0r/FG4UVNNdWKOWStzCaFq
	e0Y1qJed6hmJSpIYErrAUUNQD9RBeCJAITq1xmLygfZppmwhBnoQncgYTbBXNJ18OX/mYotL5HXAf
	o42OCj+uxE6fiff6rh02BTXtFOP0Zf0pe81r6bzoRH7MIR7vw/LZdTe96g6+qZlw4r4BZbAaVKTXd
	7t0NK+8g==;
Received: from mail-ej1-x629.google.com ([2a00:1450:4864:20::629])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLSW-0000000CCnO-2exw
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 12:28:53 +0000
Received: by mail-ej1-x629.google.com with SMTP id a640c23a62f3a-c59a1620ef2so297714766b.1
        for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 04:28:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028923; x=1798633723; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HcR7U+fSbBuSgD6XfzoXNKBDFduk9xCJXhgWmXiSiKo=;
        b=uToNcgoOKKyeIcVzGw9FS/OMS4xQS152rex83tef7ktYDQT1qQWIyZArH5qhX24fU5
         FTLUClJSJo3+eMNVAmXDSMpPK4nZeOFvnEkT5GQal1g0keZOqqHBv1ySFnpVFST+jN2H
         A15SWlfWcVE5I+/ApmuJp41p2pH6NI+/0B+XyqtApdgQl0ulsJg84OIDRGXIDR2h5p6f
         7xwxoarkMcWQ0sVKqC3tV2oPdpOXx5QHX1jYxjx2Ebx+N5ZpW/VJtGW6I2252CCnt2qR
         MsNsAXO7QruQoxLJIh/0vKAj3xquwvTOl5nNDD1Q6zlVYQqLsyR4N/KBxEOa/eTC78yN
         zXRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028923; x=1798633723;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HcR7U+fSbBuSgD6XfzoXNKBDFduk9xCJXhgWmXiSiKo=;
        b=T4NVFH3SbUVuUj4+ZsOwexyLXmRBLDY0dJ8zI170Vu8TJEAd8DWhExx5JDuYZCULFI
         2uVtXFrNWYxUZLM1ReEYafiB01+PLNJBaMPLxFb6ft8ul1FthecBC4KdkSYJmLsSW/G9
         d5+tAo78XuQ0n1U57PM7F7Zkg3jifsqTSk+K6RCFCAoRs6r92rMc3fG8EE59wJLSnj4d
         vzFFDsBeNgY2yUTNu0S6iu4Qv5rbOaJMgJzdoHGwgVX011ce+W1fJqXBZ2ZfnYqgvlET
         dziI5rZ8eeLANgMlq/An8Os2WNej0EMN0TutbjDQ/jiiPkRSJPIKliuE17qZseg6Xz14
         r4HA==
X-Forwarded-Encrypted: i=1; AL+hErFCzoMsrW8wN0BgylmgzciXo0i+6tCBZnRFBb2FtwcRBy181DgS6G8Em2FcLD7tzHRqk7z0hJ4=@lists.infradead.org
X-Gm-Message-State: AB4q+uHx3TdzI56BligB3fFHS2w4RB6HLfR1+qVrVdAugghsGjbv80TV
	vgdU4aim6iL6dNlzeNiyuoC/375J6gedtKCkX+il+OU4piRxxfodmz46wVSSaWoCa6q12T4clp2
	E5HctTQA4
X-Gm-Gg: AZFdTZe7XlyiYKpw6PI+42Wdc4x3Gt1egTvKf82i0CaQ4+lFnQXH4ljY1IP7jl3wMq/
	4xhVw3L668PuX91NXrg+YQKqfLZMuGHMJGopgN00aZSUn1pozPE9DnC+5IVWJ+2hQ32d1+YD5xK
	Pf5ytkfP+sAngcxJ7R624ZtG3x62r6x+slG/ASL1NHT8i6/PYhM7zfzFgubnrVz5dl4dGXcE1CO
	woXHi9z5Z3PQxWNkq58/PKiOT+UqDnQGbOFbEHdwXE3flU38XbjFUjKTAyH5gOhb2hGetmh72VP
	aRu4zzfzmRJNFk+51bZibt5cCEJYTykr20mq2ViwJwEbTfD5usgwMy/02JXEwWbxsI4DQNiGiD/
	48AKrfuorFZ0mR/UimxnuGuyokfZxxZuG6n9XS0/Abej7IrrHpZ98w/KSTxhxmajsccOwm2wDs1
	nQSuT8uUWrFQ1VGVaM/bcnYiPQERB81zHQ1iBSDbH/uuVoCIl2XGgZS6psRuirWcc5Sto1k9RUW
	HxrjJFduMnaFzWtEVb+zwgcd1HowqqOqagDL+burxA0/6FWLkiAKT7zV7FQvRK/zYl7sd3QFZhF
	Rq/5H76vwb1rXIbcJRnZIJFJmkLzSrayo1k/BSEDK2YQnLcG3J7LHwa3skHJ7CFDyeTKlZryHpE
	7GmJsmDfaq3MSUJIn5+svn/YEJ9TSnoH4EIREucdTAm5nf8UykvXHfU9dJgTBkBIyB32FADMZv3
	EYB+iV2b8p0yBJ6Lei3zMmBTyA4NDSC6/cwRQKnZ5psyBG8uqBsBZnihjaoXSdgAs9ZybpI1ShN
	8KLOAy7tEN2DHT2dy/Gr7GTFui5h2TfJ2nLkaNH3iGKD106f4UOzMIgfdZ9YaElCSl52/HQTZR/
	d1zW/nP4RDelTscA43VVOwSXBxaQHI996R/vC8qGCCfWsdJVBXUcU64=
X-Received: by 2002:a17:907:3e07:b0:c59:9fd6:4c7b with SMTP id a640c23a62f3a-c59ea8258c2mr366077966b.42.1798028522545;
        Wed, 23 Dec 2026 04:22:02 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de1bsm323884666b.81.2026.12.23.04.22.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:22:02 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Kalle Valo <kvalo@kernel.org>,
	Dinesh Karthikeyan <quic_dinek@quicinc.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Roopni Devanathan <quic_rdevanat@quicinc.com>,
	Sidhanta Sahu <quic_sidhanta@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Goran Sustek <gsustek@gmail.com>,
	John Crispin <john@phrozen.org>
Subject: [PATCH ath-next 06/12] wifi: ath11k: reset the HTT stats types above 31
Date: Wed, 23 Dec 2026 13:21:46 +0100
Message-ID: <6c3ef0bdaf20ef3867353067cec9298b64463e77.1798009677.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798009677.git.julius@bairaktaris.de>
References: <cover.1798009677.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_122844_868979_B484538C 
X-CRM114-Status: GOOD (  11.17  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

htt_stats_reset accepts types 32 and 37, but shifts a 32-bit one by the
type. On arm64 the shift count wraps, so a reset of the PHY counters
(37) clears the pdev error counters (5) instead.

The firmware takes the types from 32 on in the second mask, set it
there. WLAN.HK.2.12-01460 for IPQ8074 keeps the PHY counters even then.

Fixes: ac83b6034cfa ("ath11k: add HTT stats support for new stats")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c b/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c
index 018902d7cafcc..1c1a98763537a 100644
--- a/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c
+++ b/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c
@@ -4867,7 +4867,11 @@ static ssize_t ath11k_write_htt_stats_reset(struct file *file,
 
 	mutex_lock(&ar->conf_mutex);
 	cfg_params.cfg0 = HTT_STAT_DEFAULT_RESET_START_OFFSET;
-	cfg_params.cfg1 = 1 << (cfg_params.cfg0 + type);
+	/* cfg1 selects types 0 to 31, cfg2 types 32 to 63 */
+	if (type < 32)
+		cfg_params.cfg1 = BIT(type);
+	else
+		cfg_params.cfg2 = BIT(type - 32);
 	ret = ath11k_dp_tx_htt_h2t_ext_stats_req(ar,
 						 ATH11K_DBG_HTT_EXT_STATS_RESET,
 						 &cfg_params,
-- 
2.53.0


