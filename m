Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF9A360A3816
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 12:21:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cQAjgnPB;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=NSuWrZfM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6FEUnLBgcP2gH2MDba80rhOaly4QSogIVOIGpk6ao8s=; b=cQAjgnPB1kMa1m
	0kxeStsgEFLBetPyJfYEuXG9Yzmi/4Sxyr/ak3JUq7A7jsn9DvZXGUUcJjb76HjNnbSVZq1CDiKpe
	5Fw2IzOzz8w11uYq6aIzA6FgUGcG6fhFB1CrH+iq/pFnjMJTyFMP8N+JIy1edj5aEx1URLVH3tIJ7
	Fd+nyAnAmrbI60MZOfj4EkHQB8LC38qvbO9lZnQUUuzAyincLLY0/t/OkadO6jXQdDE9K35k5CvUP
	qDkAOo4Y4IByuMABl38OyUYXhtXwe5NgVE+BlUs4dz1E2RqArJNNGGLaUxM4LMv3Eo5+Zo7egAZvv
	O7BoATUyuKIKBAl2FDBw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLLh-0000000D9A9-1Ajd;
	Wed, 23 Dec 2026 12:21:41 +0000
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLLX-0000000D8kr-2jXB
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 12:21:33 +0000
Received: by mail-ej1-x635.google.com with SMTP id a640c23a62f3a-c50aaad19fbso216048366b.0
        for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 04:21:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028490; x=1798633290; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6FEUnLBgcP2gH2MDba80rhOaly4QSogIVOIGpk6ao8s=;
        b=NSuWrZfMq7kgm7XcmGhnMSbWq0aPVFjCKWWiEk1Kmq6uN5GEIRCtLgRSuXkflpDCvH
         n+Hxrdnl4JDtIgfK96DRghVPfgy+4sbT1d9YyOJakONXugDELgkKMJnD27RW1bR1+FXV
         KPgSVtCFSgfF/dAVUt7sU7bSEDNkRZeaTOeq/C1yPWEjbccXDYgCecWhwjz5cvS4k8Tz
         HJyOv4RGQ5Owa9mLQbEUMQ6xrHZIzDwR2EB9haWqCEJZWQqnh1eacQ/4ZRGwkHnE5OJr
         kKN1u8cm0s1ECPoMTtE8DJbKgULbGm+JqT2R8/cgWACj7dKwOblkUDcJZIkNB1P+308y
         iLYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028490; x=1798633290;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6FEUnLBgcP2gH2MDba80rhOaly4QSogIVOIGpk6ao8s=;
        b=yj9EY3ybdXb8Jrmdr8BK4McTO26t1m8dp1pu+fZifNeKbLbxXxBOJGPK5ljntNcRue
         weziB/Jui+EKxZOvj4B6JwtSLAqbppsRnkwypFZNGa3W4r0tNCUMm6vwCPpR7vcw9cr4
         LbP3WWEfKt5ntd+ksRnL4+6jqCat5UNxn3fzHSyv6hO1gNHI+Kz5IuY7LY/N9i+vI517
         OLc5A4IEnFhlnri/LyBTumNP41AjQD5uyhUdE27G822hDOflaCG1TYJuVL4MSzavzw8R
         iJmG/X/BSynusKfICYtFg98ulLFrXpf93opIK2U9N7LE4PADLJ/nbN9Y1Xt4ixGbo/F6
         FW9g==
X-Forwarded-Encrypted: i=1; AL+hErG+j5jmKf5ARKvHkHSk7Nx1C9WK0+ttXXqL/OL2fjIgfIJR/r2pOeQ+kU+PbmELGzcHBWZJZEQ=@lists.infradead.org
X-Gm-Message-State: AB4q+uEkNJJH0vjDYepEtNGMPvTe1JGX40KW1MDO+CYVvcZI+6SzFCcl
	4NEcMdCGlWKhi9hPuoa6pIq3xsFMoP7W1o3/6Pe2/PJsPgt01iyUIH0HIdFN2PoRMA==
X-Gm-Gg: AZFdTZdInY2MXz91o5KvrBjxQS91GOeb9BFjr8zXmhvum/dF59M/wZv3xbMq2EOmDsz
	/qHsFYEG9ihkOnSStdBUYVCTnsX4U1rasiRHIeT2iWZssAp+oAcJeo5YcwXlp4FqKatlF9x/WNc
	ObN/lH7evfqKp3tTZwTJT7KrgsbwqMQy4yO3/Z5YNNrNkJSFm0h+jb0/wCoTCZZecvq3Cy6V5/g
	mf7DeNcagiNvTH9Wlc+Wkz63m+2ShXG7o79yTwMgHEoXyXAJCgYRc9yRXGiU0ihEmzYYbXWssBi
	eVCon1DsZu50yCXF33qKCTPkUp7Z6GufC8ZPVIZPd/ed6xGbJ1l0kONDckNLndXCsgg0eqnyT/z
	MASXaR6aGyTOZKAl/eWtmkIWkYv77Qz/jli4o29O5FtWqP5FkoJMeSgyEs+AosJaiPzbHM05E5I
	HI8Qryv2oJShiBSNDhWf9FL/ccTUp9Ny/xFwuIi7uVbc1dhifMnvDmWq3FVuhUos1uQVwqoVDru
	jbY5h9NDBdxu5caeih31jaJ9xzWzlCs8gTH8n2EbpG3QloNGajv+uCJx/FdHEqfnrbT2WIgwH3v
	SYy/ayUhWXkdEfaW+pOEiLO6Rr4ScY60cQIg3gHdg+2UVq0uBYInl+tajo350qa7r7y7PRe9cUU
	slVMPy2O6xnfBAoZmEHrO9UkJR+QBtLiiQmM4rkjpTr1vlm5OxSfAw7340qfGwIlzuqxhHZM9At
	Tw7CK92f+cZBiDpuVTIrLRC+WclZ5fiYrY1b8DjcLykALGkL0CGCGsqKMu5sNuCyGHCFN8JJzsh
	nT7yVQuWuo5fwJdZxa+x1UFExv9w96LvIP2d1nzFOZrtJNvnyJg/9Ctko9B2vuSdLQrqrQuc8Rk
	PfDMOb/+nhf218imi1DaersqWTCaESFSLA==
X-Received: by 2002:a17:907:db15:b0:c52:732e:b36d with SMTP id a640c23a62f3a-c59ea94561amr397768266b.41.1798028489554;
        Wed, 23 Dec 2026 04:21:29 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5999fa7f9esm318152866b.0.2026.12.23.04.21.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:29 -0800 (PST)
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
Subject: [PATCH ath-next 02/11] wifi: ath11k: tell the firmware the real size of the RX buffers in monitor mode
Date: Wed, 23 Dec 2026 13:21:17 +0100
Message-ID: <29a8b068c10e63208f6368162b6e003fb550f1b7.1798009677.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798009677.git.julius@bairaktaris.de>
References: <cover.1798009677.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_042132_112307_98A79F32 
X-CRM114-Status: GOOD (  10.49  )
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

Chips without a separate monitor ring, such as QCA6390 and WCN6855,
receive a monitor's frames through the ring for data. When a monitor
starts, ath11k sends a new filter for this ring and gives 1024 as the
size of a buffer. That is the number of entries in the ring. The buffers
have 2048 bytes, so the hardware uses only half of each and spreads a
longer frame over several, for the monitor as for the traffic of a
station.

Fixes: 701e48a43e15 ("ath11k: add packet log support for QCA6390")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_tx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index cac970c92806a..d0015ace5db21 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -1232,7 +1232,7 @@ int ath11k_dp_tx_htt_monitor_mode_ring_config(struct ath11k *ar, bool reset)
 			ret = ath11k_dp_tx_htt_rx_filter_setup(ar->ab, ring_id,
 							       dp->mac_id + i,
 							       HAL_RXDMA_BUF,
-							       1024,
+							       DP_RX_BUFFER_SIZE,
 							       &tlv_filter);
 		}
 	}
-- 
2.53.0


