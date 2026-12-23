Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62134606A337
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 12:27:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=twGxEh/7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=hbnweS7+;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ZI3qlsjY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jduPV3A5EGYbqFxvKmwOR/D/Q2FtZULAuIEcQFx4BT0=; b=twGxEh/7lc6GIu
	3ROT5O3mlTO7Kenv9VnI32WifsA/e6WR+XgEBS4doc/OY5vca+Dd+7V5pM96EVWig9BYFASatJXeO
	8dCbXAtW1kGJh7eBas8cDROEusZLd/8WyMhCUU/d1iJemwLplZNNOWmq29FPF1WLRy3P6P1FP2t1d
	anStXjrcNZHkks84NW3S3Bv5LsPSdO4iGmmwOeOfB0hnszYVsrPSWhjhU4yrPLp6saRT9nd8zXYIT
	I5hIvPScXASHNwY6v77NFeCyK+CEvnnrLaWV933F+ACA+E6DXT6HtNtFPI2ctQ6VEI16Nnu7YmMX4
	ZeJbYzi8cw6faYQKbr9Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLRV-0000000DEKh-1qLl;
	Wed, 23 Dec 2026 12:27:41 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLRF-0000000DDsI-2yWL
	for ath11k@bombadil.infradead.org;
	Wed, 23 Dec 2026 12:27:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=jduPV3A5EGYbqFxvKmwOR/D/Q2FtZULAuIEcQFx4BT0=; b=hbnweS7+hgkZBLFq5tMN6d5zLj
	a7qv/jfJ/mxH4Wa12s2G/Z7QI14P05iVJLOGTHthuObCDfCaKMB73CLSWb2LLB2sS7gbzBlw3kKHa
	eJrwX1UhiAM5suBd8FgbjlRJPi2UoS0tREfrZWjreBeyCNz5vJenpbDq/ItC/xhtsPOSMNcf/JVzY
	AsZMPLzvDeSC1VpUCPC9phiXus2a60L9V/kQTZEb6bYApUHdhdhKIeNLF47zUgCjgFQhLaJZvrghV
	shenSGGl4W16X2kq/loGo9KwYARqLe4mNGokjHRzYF7yTZoYtwQDvNBs1SoGFy+lA2aVE3Zb24MVg
	TmDWzfMQ==;
Received: from mail-ed1-x52b.google.com ([2a00:1450:4864:20::52b])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLR5-0000000CCEw-2r3l
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 12:27:23 +0000
Received: by mail-ed1-x52b.google.com with SMTP id 4fb4d7f45d1cf-6c8e6b96538so1912595a12.2
        for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 04:27:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028834; x=1798633634; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jduPV3A5EGYbqFxvKmwOR/D/Q2FtZULAuIEcQFx4BT0=;
        b=ZI3qlsjYroKh6vpmRN+DulbK8JLe2dbHAN5ZyTplNRAEo0nqDmz5nk9MTPjTWvD5jg
         3Xpk7yZuB2Cvq0syEgo19cu5cy8z19YR/r5P2P2RwK1g/K/C0G89dlQKi/61Txf2nBFe
         eLybunkxe5VvFnF6nIvZ9mcGzer21puPqba1VLeFJB96sIfBtWBKLPaXaAygtjMYq96F
         Ub4xACwFi2uNw3CCd5yCkQiHjFodIE12SD2JFmAo9TuY17Tv+wVos53WA28SfKcedTMe
         8SuedoeBTMQ9Lj9SZ990FovLnxUl663bLGhMp3RA3gJ5e4k6Vz88W0bdaaHuEBV3NECh
         EkZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028834; x=1798633634;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jduPV3A5EGYbqFxvKmwOR/D/Q2FtZULAuIEcQFx4BT0=;
        b=jbSYvFt+CtBAf60ZoCtHWdgE3rjAJLLXWhuJuI4Qpy8ml5JBnSgWQaDra0Y+m1X+eo
         ltD6ahePbTlQ8ad0tHhlKrxiQ7PQu1vbfhlhObu7NTLxyphiv5NY4E6FrjMVluxd/5Wo
         GQbiylpmJLTqgRerEc8OHebC5mERYZdWfxNs+/Cq5RXM6YeacTKZ7zZAT8cOxc9h3Whu
         grI5b03Pj+aVLaCjV0WXQXFS1HIyVW4HMZN+eA/4wReMv4dG47bVNwSxQ0rh4Boat/rv
         z1amBNvTLot94UNi+57ifEAOjOIYsk3/djECcFphBzs3DVfkjE5iRcULeyXcYTfw9jIh
         n9fQ==
X-Forwarded-Encrypted: i=1; AL+hErEVw4fCQywYvXbIFdx9fKD5y5yB8glUDMR7xQo1/CmfkJUgIVb5Ou3TCHnGhMZUjNDQ6W71aAI=@lists.infradead.org
X-Gm-Message-State: AB4q+uHlBCQTxrzogrkD4GDkHyFG3rcAwRMCzZhiXb67MaysXPMYoYKl
	gJDpVmUheW4uZxD3Q8popHpl3CQhsLLV1NjUFSAu6XrMV1SBxf+4hGNJjy/joa0IWA==
X-Gm-Gg: AZFdTZeorVxkFb+Bx1oP8DINjVOvw1Z0yA2ow9BgWcI8b2oUY5DVZexP5rH1g5j221C
	U/4imUN+mVAPmQhILiCFLybJEB7PGLuSG8ZxQ5YBxCE7L5xlgqxNN22gLtmUBVtFh9nfqTeF7mt
	+/oHMp5aOOQzB+nEGl4Im4kVLQ0xSFwyfLoB9bEnJAWYD2BYvqLTxfOPXeNy8kuCMnkh+rkIJta
	oysWTeQS9CR4hwE17sK1KycrOLn57quSeG0sRCml6ok8c2jp6yGzlJzaZN06g0VBon/ImLwqK0f
	sVUPRHIPuHcC7zrc5URFnphVuySYfkikd676QMgMsTQPfH3wIygH7t1YaMc71sNtH6sQOC2dmXL
	X1I52HbvM+7untRVFV/vbJf7NHqEuKUskjzuYS5AezkAJlObvSijDz9AfEu0QvABZPCrZk4kQx4
	BsNnXXBrOtY336vfRjyJhlk1upx32LzT6TbYoZUw5e9NG1fQOn4shOvpZZp912SrhEzg/i+rXDR
	wdUVYSMldcAI2/4JBMdKnwzbfyqCKhNV84GQNtJoZDroRl67FRJQtZI5XwiL63vOy0P1ABRZH4Z
	Wugy12PRMNU0webBmXCClLD0zU9fMAbHMxhdZP29TuADGuewl1zdTlmUprWH8q1JKQpJsvyisRM
	aG90hVPVeEOnLZMkqD178hPUTam/of8Hcidsj3TbydbixIFm+yndp7Y1/tCdgZTF6hpo8u/UbPL
	5JH027K9aYZIVDM8BsYS2rkX/a/VdEx91U/FkM9GA3m5m7PxpRbPrp5OWibz0iArokf8X0citGy
	DMxy2Kd7PSoF/XoLRxTXVIvjguN7sT/klFtLc7PcoNrfjvUKrMbktHN9rWyFhu4AFU+TR/s66O2
	wDebKyDFHNiIdqmE+xbQTtxDa9QpQMe7zw==
X-Received: by 2002:a17:907:1a8a:b0:c55:61d3:379 with SMTP id a640c23a62f3a-c59ea81c4f5mr377067366b.30.1798028834076;
        Wed, 23 Dec 2026 04:27:14 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb4bcsm325925066b.25.2026.12.23.04.27.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:27:12 -0800 (PST)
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
Subject: [PATCH ath-next RESEND 08/12] wifi: ath12k: print the probing count of the DL OFDMA scheduler
Date: Wed, 23 Dec 2026 13:26:58 +0100
Message-ID: <4ce5568cccb528f06cb4db1e57a574dff197586e.1798028779.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798028779.git.julius@bairaktaris.de>
References: <cover.1798028779.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_122720_844973_D5E697E1 
X-CRM114-Status: GOOD (  10.20  )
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


