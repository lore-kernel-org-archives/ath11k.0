Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72487606A684
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 12:22:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=r4zzVFW1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=bt+cN1QO;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=oHTT8F5P
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jduPV3A5EGYbqFxvKmwOR/D/Q2FtZULAuIEcQFx4BT0=; b=r4zzVFW1APmg+E
	bHPO5jFjTO6teLReebmstOGaCI9f5/BWi7xhG8qBUYXg19uRMOgfQrjVGNuFFU5Z8/DDtmITL6O71
	nuwD2ljmPfCNvReDcNAQagTIUOGraKlJBh9LTb0906vIPPUIjA34MM4R1j2ZNBJPIh018ZsdPBcoU
	jYUFtxSKeosPQ09X39FpB+0XozZl86ChnCcR8/SLlh+TGDUUehveKhMd4sPgrVLFo6dDOImOxTt+x
	Jv9QolhSNCv5CFJk6/cfPgPlBDyyW2LlTpAsiqtVhdSGeQZcWaStXX4LfH7s3GJmuQJYWq48/3/66
	5ipj2gnwvgAO/hwyajpQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLMO-0000000DBJj-3hps;
	Wed, 23 Dec 2026 12:22:24 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLML-0000000DB4L-1wU9
	for ath11k@bombadil.infradead.org;
	Wed, 23 Dec 2026 12:22:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=jduPV3A5EGYbqFxvKmwOR/D/Q2FtZULAuIEcQFx4BT0=; b=bt+cN1QOyab+KEK6PVyTrVCGsg
	Z3hvChWkcn5HClk8HmJsmWicEl8BaF+YYW7FSNNrse2gAvbewSi9B6rzTYGLA+Tv5Q89TFpsaCcsL
	D7EfsCLwftRdmQkUNgnucOX0mXnZhW7dg+ZmVZjObkH08tvAoyLphpkqjrqEAQIQHZneOVGmrn7Rh
	MxQJGqD/yUNcysM7RghUX/kpq7ONxOnJD0ySeS3iymqoRR7QLWTf5jLRlcCBHRKIsXeOCWLXg/Q+1
	4fWuxLPZMYPWvKQ+rAqLHLWihDCjLkxsTFNclXqDUiUrTuG4jmOJqaCNO26oQFfm0GTyeG8k2amVv
	IiDV2wIw==;
Received: from mail-ej1-f42.google.com ([209.85.218.42])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLM6-0000000CBKv-3VaR
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 12:22:10 +0000
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c566eb60272so296217666b.1
        for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 04:22:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028525; x=1798633325; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jduPV3A5EGYbqFxvKmwOR/D/Q2FtZULAuIEcQFx4BT0=;
        b=oHTT8F5Pj67++Cux4sVw2j6gdy1ZMAhL595dyaqK8eO3GxALxtTlPoXqqvidq4oX9+
         vdchO+9f5cmpZPsWkFVBV9fO7XwX85894Tz6kIACk1Hr0m3iQAbWcVSNaS6SAE9GdiAa
         aKhlHY5aLIOt3sEboqbAGvUidfpEYFXOfkP0vNIRy+Z0d/OhKQ2T6X66fdDeb1C8jZXM
         gbez43sEGMruvGTqjlcoHnHvX8uDk0CisHAOlMsSl3tg7Vmk7G9Zd0bThz3dJsEk7tpS
         TeM8y7pw+ln9hiwma/necsMvvPL75nxuLYgyvZFZmgMI92Rl+atcFtiCupttxnDPTUV0
         4FvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028525; x=1798633325;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jduPV3A5EGYbqFxvKmwOR/D/Q2FtZULAuIEcQFx4BT0=;
        b=DCy8OWLCp9AEmEI2QthwkCQtgipIREccaJTiRwB4IsysaiAOivZKw6s7qLxrxVr5BC
         IK6Zry31V0wStv/o9N1ILFB2LLtbAJg7OZv/h55e6x27b29feeRjrUfPZwRibjn4G1sd
         SGV0zrxRwQq1wHvTvoUZtlFlNxLS0AWeECfJULeyNR+mSLdNrU72CvyeNhITubLmfXJf
         yPIlp5N7Cb7WWuiCj5coqU7PYS6Vl+cLgXAZZdFMxyIepdzCjjt7LP5WJatDnGE7UyjY
         Dyg7H9TyNYfq541IrZe5JoC+9ixg7HBfeQljEnvDm7BcTTKs/2mceNQNzh9iKkQkyxjc
         QRJA==
X-Forwarded-Encrypted: i=1; AL+hErHSV88ZXaa3Q8kDVX5egGZkxZ6hRkqgfQYEhK1lhyyKMq4E7slRzT3NXqpV7dL83tM+sg/Qwjk=@lists.infradead.org
X-Gm-Message-State: AB4q+uHPePca1CecbkQOu05eMWlQSWiRhM2Ap+vkAeSo8JybK6GQHwQu
	u/D3jRqhSmdWoCLsWRqN7K0GsaaYbmoyA6CQygmz3t5XksOR+GIXACkY9RFgBoapWg==
X-Gm-Gg: AZFdTZcevHjFXudtdpSU8vkWm+KWCwqSRMIACJB//A1dH7eYg4pESADzmoL3Ialode0
	WoKwFCmk1Q3upAsse0/tP4VKcEBtKD2O2XWwENuKiYhfnMkj/yY987UhU0ZcQSZZcHhZDgDRf5I
	eEz/DhQDQSFrJGYB4Gcm35zjFyap5E50+4LP7JCZVcaZlBfaZsik6qiXWqEbpLyo355DedySUnP
	NCzYVyaOzDPW+2TE9CccuqLbS7kHF3FOO5vB34SEg2y2wEqDzAo5Xh4h1dBy07q2s5FCPgLSqmK
	QlUmwLqFLr186By8C93fIvI29Nld21RfxeibqZKiYcg3lJs4t9w07LhZfrDpUnHfjICNZQR2IAx
	t76a6KxXLPVlrX/50MzqzjpzKxlzfJROrSQzXKe+td0qnTRBZlD3yt+biSMWXz0opQwhuH3ySv/
	PMHx8YFkSJJe6sCJC5qqpdMDHtFppTAU4gpiBRIbxdmn07JRrNdaqP90b6/ZsncsPwhkwxE4Hie
	mfE9e4+iiD8c2svVgiobuBcIH2f44B5T9ISN6rZK/zox2a3Kt7qj3c1rChbhAzGzcYgAmEyRtaU
	HeUkknZ5UM2+BP+oaSVoj6VDavEFOCsUNb4YPPRdXmviw4ayolLqnH4Xup5gp6k1R6nK1Kn1kk4
	0cE4WdoBrJcLsU3uIoqgV+yhutv9M9ymbmalnmNg+0PD5IyGIz3v9n/gCVpNFlYgb7BsVo4LVlw
	cnU5ZGOsRKvCcomD0PPYw4y1OAuyBrcp+jCAeYpsx1IOgPXxK8WGLwGYH1o7Mqbs7T/3MfQ7K1y
	Vub595YQPTkhtKk3IRsL5F4/NcIbb6RAgzmxJ1LgH8T3KzeUNgkxqpq64Ci0ExlXKfYDYJwM+Ki
	7ATL/7HZtokL1UhRknpBW+7w3cXQKIpePg==
X-Received: by 2002:a17:907:7b8e:b0:c55:822b:18c9 with SMTP id a640c23a62f3a-c59ea805c37mr447088366b.27.1798028524786;
        Wed, 23 Dec 2026 04:22:04 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de1bsm323884666b.81.2026.12.23.04.22.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:22:04 -0800 (PST)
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
Subject: [PATCH ath-next 08/12] wifi: ath12k: print the probing count of the DL OFDMA scheduler
Date: Wed, 23 Dec 2026 13:21:48 +0100
Message-ID: <4ce5568cccb528f06cb4db1e57a574dff197586e.1798009677.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798009677.git.julius@bairaktaris.de>
References: <cover.1798009677.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_122207_286889_B78C1960 
X-CRM114-Status: GOOD (  10.12  )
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

The line rate_based_dlofdma_probing_count of HTT statistics type 49 is
filled from the counter of the line above it. It repeats how often rate
based downlink OFDMA was disabled, and the probing count is not shown.

Print the probing count.

Fixes: 9fa60c6d4059 ("wifi: ath12k: Support Pdev Scheduled Algorithm Stats")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c b/drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c
index 0714e444302d1..4a102a028a44f 100644
--- a/drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c
+++ b/drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c
@@ -4396,7 +4396,7 @@ ath12k_htt_print_pdev_sched_algo_ofdma_stats_tlv(const void *tag_buf, u16 tag_le
 				  htt_stats_buf->rate_based_dlofdma_disabled_cnt,
 				  ATH12K_HTT_NUM_AC_WMM, "\n");
 	len += print_array_to_buf(buf, len, "rate_based_dlofdma_probing_count",
-				  htt_stats_buf->rate_based_dlofdma_disabled_cnt,
+				  htt_stats_buf->rate_based_dlofdma_probing_cnt,
 				  ATH12K_HTT_NUM_AC_WMM, "\n");
 	len += print_array_to_buf(buf, len, "rate_based_dlofdma_monitoring_count",
 				  htt_stats_buf->rate_based_dlofdma_monitor_cnt,
-- 
2.53.0


