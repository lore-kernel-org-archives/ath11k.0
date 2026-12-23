Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B2D5606B229
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 12:21:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OWbyzta3;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=hC8jESfR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KW/LHW3k6qU48yB2UuJi+ji6K3mqVGpkepQOhN3vsxE=; b=OWbyzta3nZMfzz
	IXifcsj56WzCVfb06T1WHbs1hJwl2HrQo+QxwE82dIEsJTBSur3axKaLDJyD+WjsZisp9V/I/dba1
	RTHJmAF17l9wAFphL2LAPcoph5DFmvmjwhdvgA+FVXH4Qex5AP7at1Ie0l4qQb31azww4QQVfc3JF
	zllpVYiV8+GBvKMF7CN9LezFu2kWJFZ0kU3rGicmRiSul845mYFE2tasGbgveUUhZOcSathnl8/o1
	V4HnoXMfxHOB8neLia3sSQrl0GrjK5hgD9UIkIi7Y/V4ImUWOKFtWecEmSSOhuNeW9344xSHTmNLR
	HXUOPYddujbr+phV5ruA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLLl-0000000D9Km-25oh;
	Wed, 23 Dec 2026 12:21:45 +0000
Received: from mail-ej1-x631.google.com ([2a00:1450:4864:20::631])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLLZ-0000000D8os-2d4e
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 12:21:40 +0000
Received: by mail-ej1-x631.google.com with SMTP id a640c23a62f3a-c55995a9ca3so210568266b.1
        for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 04:21:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028492; x=1798633292; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KW/LHW3k6qU48yB2UuJi+ji6K3mqVGpkepQOhN3vsxE=;
        b=hC8jESfRl19Lg/44LZQwOrAjI4HvIkpx3h5f4AiI9PSuXXjuR+nZnmrKzq8Ke/vmX/
         JWnDfn2KTsjpkmlrDnAOvsd5XGJ6dbThi7871gUpA1aN46Pxq5C/DN0sbGUnTigZZI8Y
         9wdMMbFAa5aE3V4fm2xC21QIQRt4l3Jnkxeh9A3ypg7+3YpwHh990mDOCu0f9vp9GA6J
         0DEwGeDhVTV2DOeDi9rjscZCvYh4BYcC3a08suWmuFT5A71Hs/Fqq6UBRxZQgIpbV0xE
         49r0Yd4zOrneLgTMtcJvNCt1ZNDe5F9IuqkMZaedkHJq1R9ht9YCTaKACH2SA7b1Yp15
         12Pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028492; x=1798633292;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KW/LHW3k6qU48yB2UuJi+ji6K3mqVGpkepQOhN3vsxE=;
        b=UFqC8ezGGjECjG+W6+tlaHMOByrt6lRAGK9Us8H/DXt1Xj89G/ClUGWGzFMv3IHri1
         QMtbAHqEZwSa3mwNVknZBUBH5wgGqaAXywZKvdNg/ZtxARPG+LCkVOvENvWXc0W9pY6o
         Lw4D4RdplRmwWGjo81eWnY1WDuY4UEhVvJP+UJYfIgKhqIhLwSFEcl+cP/vofrWnkUCq
         IOh7Z08cr7AvxSGkpuYRB8HkHz2HzUNtww0Ld/P/4C/4AxP+XHwqSYFB5pMxAxTbo4Ne
         Nv90A2TsIyL33bmsVNWeQNZuQ4yb4OLq1sbgCzNc+6eCDErkg0lgJjwBgVkQHbdsTwgS
         Fypg==
X-Forwarded-Encrypted: i=1; AL+hErGfsFN7XuNiWsj9/1yX5SRIFjzK1Tfu9aicoyW1a6m9Kr3hSQ5DCNECxA+vkWHgxCTqRvWCZIQ=@lists.infradead.org
X-Gm-Message-State: AB4q+uHnW6giHtazeC0q9ArqBg27FsVePIfweVdjksrzt9DqHXXJFgOp
	HAZ6x/YAj5XrhcathM2HUFK1cbjTdlz+LniMsMydNLTwb9Jlez+5MeXSTlqbjXHs6g==
X-Gm-Gg: AZFdTZcuKpSG8QiW+e3q/b7lXvxbRaDepO8v/QKgHYZ0HQskYwW4EcazlVm+WBujCx+
	taqVTEL3+CpzBW+zlUEjqCzOjUckX3V3DWmV1vY1KP4SJ+u0q+EhZ+RFSi5Tnf+e5i29aDfqkRu
	LpFeHeQJuLNfMst09D/HNED7y75Q10Boo19d+GlnxDhenmYDW0YDlEUsNkDNn5thREBAKTQWpbP
	2lnnXjkMyActFr4/ZjQFIzPw7rX27YAUxSZHMtS18SPiDNuA05er/qG55fTcAEkmogSH+oxO42x
	sHW7F96EGYQ1QHa4GY6Ieeti8bxHNxiGz7AlATao6N2jovPRXVC8M5jzLhABIP4O+AzpZ7uponH
	71C7TMN++NdegCdL/cN9FPqUtAIO3/X6LB1YoTlYmqchMPrWbOOfO/2mhVNoSOF6GkZTG5/duu2
	pQblI0gIqbwBsA8ptS3ia+Ql8P9CryY75wINyfi0SeOsA3waCgzr4YQyJ6H4V1XzwZb6hKZSQf9
	KSWee75UoSs6BV9fXdhG+FHEJFZi3fqiJEsQctYdPexQVWMaBZ63y1gXM/JtRu0IBZeMBHWZKJ9
	ikA+zslVTbTVuBHAA6ocSr8AljOY2Xdgphf3KQyOCJjGd1YZA+vJr+LIiq1sGQ/4zJsbWWUEbXL
	/m/cwIStopGEyHX48aH+536RtwW70FaEz0U7Fz5VoCr9BR6NU31003pe9ejzdn4iIJWchvIQH0P
	MBR45nSJxXm+C+Kad+UERVmBRiRKrubqdmiQyTx7d3xaVYR2Is1Nk+BTjGHDvbY8mKa2bZrfEAI
	+VjzWrWbz6zvVu2a5m/l8LBGO7dIGB73KEbZ2yX1kaYKJq+pHG8SeQ9htVTUZC0me8l5wbbjT28
	gjAVMz5GEhi3qC6pnslzz0orj89YajqRbw==
X-Received: by 2002:a17:906:478f:b0:c56:bff3:7741 with SMTP id a640c23a62f3a-c59ea923795mr400057766b.44.1798028491573;
        Wed, 23 Dec 2026 04:21:31 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5999fa7f9esm318152866b.0.2026.12.23.04.21.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:31 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Kalle Valo <kvalo@kernel.org>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Kang Yang <kang.yang@oss.qualcomm.com>,
	Aloka Dixit <quic_alokad@quicinc.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	John Crispin <john@phrozen.org>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>
Subject: [PATCH ath-next 04/11] wifi: ath12k: restore the filter of the data ring after monitor mode
Date: Wed, 23 Dec 2026 13:21:19 +0100
Message-ID: <6db698b7ff58dd721051c6e658316eb0560c4034.1798009677.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798009677.git.julius@bairaktaris.de>
References: <cover.1798009677.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_042133_844671_353AFBCB 
X-CRM114-Status: UNSURE (   9.80  )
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

WCN7850 has no separate monitor ring and receives a monitor's frames
through the ring for data. When a monitor starts, ath12k opens the filter
of this ring for all frames of all networks and leaves out the TLV
offsets that rxdma_ring_sel_config() sets. Nothing restores either when
the monitor stops, so a station goes on with the filter of the monitor
until the firmware is restarted.

Send the normal configuration of the ring again.

Fixes: 4cd8b48f5d88 ("wifi: ath12k: add ring config for monitor mode on WCN7850")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/dp_htt.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/net/wireless/ath/ath12k/dp_htt.c b/drivers/net/wireless/ath/ath12k/dp_htt.c
index 25c1f915defde..acccc929a8697 100644
--- a/drivers/net/wireless/ath/ath12k/dp_htt.c
+++ b/drivers/net/wireless/ath/ath12k/dp_htt.c
@@ -1286,6 +1286,13 @@ int ath12k_dp_tx_htt_rx_monitor_mode_ring_config(struct ath12k *ar, bool reset)
 				return ret;
 			}
 		}
+	} else {
+		ret = ab->hw_params->hw_ops->rxdma_ring_sel_config(ab);
+		if (ret) {
+			ath12k_err(ab, "failed to restore filter of the rx buf ring %d\n",
+				   ret);
+			return ret;
+		}
 	}
 
 	for (i = 0; i < ab->hw_params->num_rxdma_per_pdev; i++) {
-- 
2.53.0


