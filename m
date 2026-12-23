Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAE24606B202
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 12:22:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=42pbxJvf;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=evXmN4Oz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=aTsVgv7HLOxR1gMeCEzrNGXcqkqmmo9TpmKcomtBVVE=; b=42pbxJvfGLHwSx
	bOsVwMo0KG2VENxCwvg9Vp3TzZQ85+zuiAkKUps73PfZ3dVYNWuofQgjsawI+Sbby1PhXkyAix6rU
	TfiyaythuJu8tpPglRBQ3Og9iWQKMZF+F0/7ebxaKfKWlwiwE+7Qvb78dzM+PnD5lwBSDDtAqvRcl
	QpbTMfUk0jfONwI+ctq2lSoOY3+SBGmcFH0xcsgYwwUu2i0OpbEGfE5EvHhQFjPjEb7DhYZh1Va1M
	1mLWFWQSupemIaERxQW5mQ0j9I8LGGR2FSpc2R61KIjCAPhWKcpHTxM1j2ygFabvevSPENPnBaIyt
	TstrLDizpVaoN4R1ThjA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLMG-0000000DAt3-46gC;
	Wed, 23 Dec 2026 12:22:17 +0000
Received: from mail-ej1-f41.google.com ([209.85.218.41])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLM4-0000000DA8l-0GnO
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 12:22:15 +0000
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c56c646b924so273724766b.3
        for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 04:22:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028521; x=1798633321; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aTsVgv7HLOxR1gMeCEzrNGXcqkqmmo9TpmKcomtBVVE=;
        b=evXmN4OzbLB4pJ2cAAh0qsnyBMMaDAKPXkn83MawXvzKG9cgl35hhn79eDBO5Pmt3p
         0eNt8OJEtaEqhHpgHdmV6TRoQMgtOpsWo1QLTMttPW6HwYinZF2fuKSXga/0aHZU6lim
         ClEPXyS398y1d+Fbb6BFWmrRdCQ0256KvP8ZJUGsZFN+CX/tzRiF73dkeYH/I660FYJr
         k8CDWGkWqpV9NjmS14F0Mo3hbv70JhdzgRTYYA+aRLfTYw4PGKr39mGia4qDG3uYYvHT
         XDTf6b9rfNaRIQeBvarKf+myqFjMRK+v/LhEnHepuxMtI/4blAhpDenfVDzAsovC2QC+
         SnjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028521; x=1798633321;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aTsVgv7HLOxR1gMeCEzrNGXcqkqmmo9TpmKcomtBVVE=;
        b=sUHgzvJT6y9OH15dnUGQK9Av+F8ptV+79unSaViJHTh5H5ZWW2t92Nn/xF1TzaGznK
         X/NsZHaSrX1Jqi4YcQdIii7L6nqHFsFlYmoSMZHkr6j+8JGcT8O+cPUS38Hp8rYhhpcw
         BlcxZ5ujr68T7K3kilI2xy8/63KhQoz8hVv8oJ+d7uWjESUFW1qq8U/DrIxqBtS5PWHN
         CIeJ9iujkss+aS///uiiUX8ckJAJGV9906qi9U/riyv4LM9EMgrZOXbgSnpwj1CG/DDh
         p3Q1O2KAMBwkVNTMM3wunDUWjzqWGfCkAfUhb4Gz+0a/EZtDPu9IIoO6H4G+hbzqzMvJ
         ljQA==
X-Forwarded-Encrypted: i=1; AL+hErH+kCagcsXkXNWh1eU49pe9bEYk1PVA+KTUWNDXy/nFJboyeSeLoS4aZmtP+mfClyhH89UoI18=@lists.infradead.org
X-Gm-Message-State: AB4q+uFnA44V5GjI5R3xSN5syauPTghugWN0bjP7ys4c040QqVZQlZCw
	33B0Q4FdaTHbuQHFIM4UdAuZcGN3Pf0Vd6gSsUcbje4DcLj/yRwnOofEueUT2UTyVw==
X-Gm-Gg: AZFdTZfKK08u5sucudtVWUGpTSTmeIxDN/o29Ucb5On1Gh4NQek9HXoWnTQNwEW3WnI
	SGk4LqKyTCtKXVaeExo1qhS/UMwzUUR+w2kIvdwEkR/xuzCqhLTFkFDCN19LfJH+CMrmeAH0hX4
	XOuHwjApEfRvb/63f265sjtONbGoGA/qXYkcs0cmvB7c4zxwAQvou/3WOIe2B8qnHx0Iyn867er
	W2nHLE0ok2puZTfbvo+qK7HuDxxybqXxKqtsX4Mv0hIztT6U1OtIWfT755OV8AuNWN64bWsESJL
	Qn8ubtQJdAH6Wfyoo5Nggb3JB7lTyR/eWdHPkyQrY1j9n77Rwhdpf8AXCznLfBK+IzL8tAWYSv5
	/EYYXhQJekHvjk91oV/pU8PGsRYsGz5OLHZ310Vrgl9SOuNjugorIqWXSXlonA25MfvuRdvXNW3
	0ibh8Hsc5AXQWbuX8g4rWcxCvwP0WoKFeWbKFmsO2KqDHYPJfJsQGKT3Olg0zUUAtS86zG9Mn7q
	I5YslIfN8DVnxvB9BlINWpM2qZJup/iwru62FiTrgH2dXh+QGjfNj5egn6zNQCQ8K6eyBPbwLDz
	TBTcqgKLrOJK4nWugjSr1a+je+grLO9xsAborFIxFji9/XDjhOihKjoo5RQOr3+GE/OYL/ooYZu
	tFv0lQEih2BColB+0M2m41Fv4IlFXjmXk8qv/HJE3UHmfLctm1OiNPg2x+HjH6fx5axyH+kQ6yX
	UCnqObBdE9/H188WtYlhjIC7Ubznhakjv08n/y2EOubdkXgDGTxG8/uEdP7ZNQPG31rhjjI1H0g
	LeIf3FhHqCbltbZFsRsFH/seAaL4bhVIXgLYMreTWTBrHklEfxAj90vDbk/UO/BzfF0quT9A5KH
	3V9Jv9ztwVgIBfxQsBmpFrvwGL3xv23ZZSo=
X-Received: by 2002:a17:907:ea6:b0:c55:5609:405d with SMTP id a640c23a62f3a-c59ea9401ecmr318880366b.40.1798028521431;
        Wed, 23 Dec 2026 04:22:01 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de1bsm323884666b.81.2026.12.23.04.22.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:22:01 -0800 (PST)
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
Subject: [PATCH ath-next 05/12] wifi: ath11k: count the last user of a full MU PPDU
Date: Wed, 23 Dec 2026 13:21:45 +0100
Message-ID: <5f32f76f729395140f73956c616b1fd1d13ef057.1798009677.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798009677.git.julius@bairaktaris.de>
References: <cover.1798009677.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_042205_336291_96718012 
X-CRM114-Status: GOOD (  11.76  )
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

ath11k_get_ppdu_user_index() and ath11k_htt_update_ppdu_stats() loop up
to HTT_PPDU_STATS_MAX_USERS - 1 and leave the last of the eight entries
of user_stats[] unused. In a PPDU to eight stations the eighth one gets
no entry: its PPDU statistics are thrown away, and its TX rate and TX
duration miss the PPDU.

Use all entries.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 17623496d968e..c361472fd40a3 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -1231,7 +1231,7 @@ static inline int ath11k_get_ppdu_user_index(struct htt_ppdu_stats *ppdu_stats,
 {
 	int i;
 
-	for (i = 0; i < HTT_PPDU_STATS_MAX_USERS - 1; i++) {
+	for (i = 0; i < HTT_PPDU_STATS_MAX_USERS; i++) {
 		if (ppdu_stats->user_stats[i].is_valid_peer_id) {
 			if (peer_id == ppdu_stats->user_stats[i].peer_id)
 				return i;
@@ -1518,7 +1518,7 @@ static void ath11k_htt_update_ppdu_stats(struct ath11k *ar,
 {
 	u8 user;
 
-	for (user = 0; user < HTT_PPDU_STATS_MAX_USERS - 1; user++)
+	for (user = 0; user < HTT_PPDU_STATS_MAX_USERS; user++)
 		ath11k_update_per_peer_tx_stats(ar, ppdu_stats, user);
 }
 
-- 
2.53.0


