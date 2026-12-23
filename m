Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75A73606A6AD
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 12:27:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SXRk06ZE;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=lwhv4Qcs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XXdBcyaw3TUs79KqxjVqtJ0aJKSrtvE+9Dej4Jtllok=; b=SXRk06ZEdpFqO5
	UddOtWv3EBXsiZ9JuCCDLkoFxATrzt1kIcLfR1ESG59GaTn2f9uQltCsiTPpO+3Eq+f5EHxKjyiTp
	l/xmBBgygrFRgW3hdKkCcy2rvfRWVZthgY1v9yyZ/blZvgojPD07tJLwpFX02zzUGzV7nvXi7zB48
	ZOWzTZLb4x6MqIylRNNw+5pTvUhe+DEu5HsNm+kAF0tpjvGvtuGMgfQPIdVrNJrYS8LrK5/fylyVF
	zv3uFCAGdpviRAREgl0wSBCJrMb0fSFxQ+iiqyg9lD7gHXf5jhwpvHdY8miHgQkocPFufoyyUeaup
	mKd8/W1m/NPV2YtVOtzw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLR2-0000000DDbM-3wlx;
	Wed, 23 Dec 2026 12:27:12 +0000
Received: from mail-ej1-x62c.google.com ([2a00:1450:4864:20::62c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLQy-0000000DDTZ-3BlV
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 12:27:10 +0000
Received: by mail-ej1-x62c.google.com with SMTP id a640c23a62f3a-c598f0c533fso263537466b.0
        for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 04:27:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028827; x=1798633627; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XXdBcyaw3TUs79KqxjVqtJ0aJKSrtvE+9Dej4Jtllok=;
        b=lwhv4Qcs9lMVrtIfzdq1qFD+QM36iYNTO3vcwmUyouaBhSn36Sc7BrsXfuHFk1uLVZ
         rzM3CVIxVwLQrTUDPQzSnEagSAoLYHXZuZCch3EGqqBGtjrK485GhbAkLONVw9TZoi/+
         0ZRwg/pwK/jAyr0L/zbqYpKm/crAL3T0s4EDlb7Hy+lkHbMtSEbILg3Rof/RkdykIk9N
         vJ3Zp4ja8CY5mJ9UPVI9x1tDwkvpeuqpta2LL5pAiro6/8vhhHbt6JonMyHlAzcTsrpM
         2BqgCH+GvbBjlslIvuOKqcq4r73Pw9pEgpVz85KiW1ulc4KgdFjEpoSr+eLtffwSzQhq
         iXQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028827; x=1798633627;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XXdBcyaw3TUs79KqxjVqtJ0aJKSrtvE+9Dej4Jtllok=;
        b=LSJuyKTI9crR/nzNZc8M7hln03PXqhkfjNsKfDStjsavVEGxxKffwnxySnN65GGPS3
         yb0C4I23P5ncoSAN9n1b4bPJZzHodaGaeTESm4bsg1Jpg/rBpx2dhG85ej3fWZTTtAIn
         2lunyE+qtCmJR7h6220Fpgb5jdWrelxgMR+zcm76S9hlYMPAmSpifLRJDfZdM8gaZDoh
         RVUIJOcMftM3qP/PPpjlbQv69STa37T+8tsxiw+dEmxxpHLCEw4yO4CnI7/GpuPsZKtm
         VRxpvyui2HW7dAocd2f3tHcTLebrFMBN3XTvI+P9MfYLCtRBRPz/fZlukJm7s+90fXlP
         0GfA==
X-Forwarded-Encrypted: i=1; AL+hErFr28w5zu+i0ajVNGlCCD8NOYmGyZho8wjlfATqSxz6ypDckZaigsQ3BtixvM7x/J2DQGuERhA=@lists.infradead.org
X-Gm-Message-State: AB4q+uGtXd+y/rk/0WIPsPC3AFEktLxY7pW4D7W3PM4uufYYaznp3aKW
	lwCRZfPuaDMu5tlCncSIutNIrc6iMPkkXC5AEH/PfWc39C1owx5JDH577K1orh4vVw==
X-Gm-Gg: AZFdTZfAuoeSLiYXrCWezz3vsuunocJaM6wz7orVnMg5WN90GicHFZVFtO4wUlUqN4d
	8hQxsePGVplc6rWjRD7NbDpsYIQ/cE4dzThzO4HNmeLhnUP3XesoIUJfaqzjHN4WFFPQ7cndrOW
	1iWtFuQa+2C2XCQAZZc/8wrcPY+DZuJ4OW4Ftk3drQropvLt4mMB6U5l18x4bGzQ88WcY5VESGf
	SuIfPMXPETmdhIcGXm9oM0YRNOLajkiAni9mGOtJxHgaZEFWXV00x0jU3DnVpv4NptdmZ17eFaD
	lawIvOPUgFCLvhkB8r0TfziQT4zNAzQ03/MKqIPm7AypGQw85SuNL35ZIEsbM5kxo1ZCMY5OaCe
	fSldH8+8ETz2ihXmdbVtPG5pYuoAVn0cqIt0ezsKfSm88FkDGYd9kK/S8/Ihqr35nfMQ10YGXqX
	V/iHcsU/8muIUiP7PlGKOfgAZx8mC1GGCBnHv9iPl+cXbb3/50ovqHUyJwWYpBD7JgAsqyVt3mv
	JQh7MJGL4FV8lSP4UzuA4rfVXYviRT91VYcUr1JpoaWqtWeVSOCkL2j5w9uD6hiNsSadoIYFpXU
	keVnDRAMb6xfpHzL50x13dbUJLAjdTOBEvcOzld/+CRbm+KVEStqBJM6Q8mjXmExWPdR/9RRo6y
	bI9quudyfArngjxMfX+AT16djVXC5sB1zY/iicMl1Mn2+d8YIRiheavnGV9VB2vehmEhpqZYIri
	sHZ6HR5L1HAIKE0KoqNGfbbXnipzZCOTASTjYHV0dYhMrQ65goOW25aeIkh7VjWSGc3aeQHf2gJ
	Ua94Z+jBsyDq04tqR1t/a9mEebAB8gKzrcbHwF77QJ9FKE7rjmABfUhlZ7sKvk3VKqntOoxtd8V
	/XK/Ady5o0CnRbmfMyFjTCzSLdexC67QwODyj9ctc/aKAn6FCkbxcJw=
X-Received: by 2002:a17:907:968c:b0:c59:8e1a:c12f with SMTP id a640c23a62f3a-c59ea8111c1mr384623266b.22.1798028826857;
        Wed, 23 Dec 2026 04:27:06 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb4bcsm325925066b.25.2026.12.23.04.27.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:27:06 -0800 (PST)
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
Subject: [PATCH ath-next RESEND 02/12] wifi: ath12k: count the header in the length check of the HTT stats
Date: Wed, 23 Dec 2026 13:26:52 +0100
Message-ID: <7facf4843871bc3e66a658f98b8ded8887ab55d6.1798028779.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798028779.git.julius@bairaktaris.de>
References: <cover.1798028779.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_042708_871357_1717A897 
X-CRM114-Status: GOOD (  11.47  )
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

ath12k_debugfs_htt_ext_stats_handler() compares the length of the TLVs
with the length of the whole message. The TLVs start behind the header,
so a length between the two is accepted and the parser reads up to
sizeof(struct ath12k_htt_extd_stats_msg) bytes past the end of the skb.

Fixes: ad201b35d3ec ("wifi: ath12k: Add htt_stats_dump file ops support")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c b/drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c
index f84f1828275af..727f43f7614bf 100644
--- a/drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c
+++ b/drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c
@@ -6145,7 +6145,7 @@ void ath12k_debugfs_htt_ext_stats_handler(struct ath12k_base *ab,
 	spin_unlock_bh(&ar->data_lock);
 
 	len = u32_get_bits(stats_info, ATH12K_HTT_T2H_EXT_STATS_INFO1_LENGTH);
-	if (len > skb->len) {
+	if (struct_size(msg, data, len) > skb->len) {
 		ath12k_warn(ab, "invalid length %d for HTT stats", len);
 		goto exit;
 	}
-- 
2.53.0


