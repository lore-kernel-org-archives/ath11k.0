Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1731606A336
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 12:27:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jBCgRtLq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=U/8pOWRz;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=wPW+FZoN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZK2x54kkO9YJsxptFdcPcGvZHoQOtzGah/DVIjxfymM=; b=jBCgRtLqGp0Ltk
	B24sVCYmsLahCQgFDmOmKoQ9So5X2bOWkDOrg/HvfipJnH/dajPiLi43/fhXPokn698SILy2ajcSa
	MOVn5DByO25Ukf0EdQUS8k3w3c4H8xbQ2eYEYyH/datMZwk6YCH+r9vs+9dWx05vcG5MtuAy6ZSEO
	qHGZAHIE93yVVPiF6s4cEBZvvxZk6l1o8YX2bKRlbnxydNME9/tc1H0B6h3BDKNh8OkxXFjXGUzQS
	tbNwBVC6k7Tx0ntPUnBtJDQ0aANFAXEWUa86m/6ErkOM47kVksCvFAn3hYUfNhgzFIZaDCw47FoNk
	fiJdRSgRFYc0qqmczpBw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLRU-0000000DEIc-3V2u;
	Wed, 23 Dec 2026 12:27:40 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLRE-0000000DDqM-2ZDJ
	for ath11k@bombadil.infradead.org;
	Wed, 23 Dec 2026 12:27:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=ZK2x54kkO9YJsxptFdcPcGvZHoQOtzGah/DVIjxfymM=; b=U/8pOWRzKeVwrBlJQ22vWycNX4
	WglU+y2QF7lLO8DrtqwQhK13327ubSWCHnUdt1ceW+Fz+GCSIZ5nVpUAJiocfMPz/7ydYoDdtrMmr
	HieZYKfyC9xGehzUFkSt/v7910/gIWR5bVAEoRQ9rPj1dWY4XlOJEP5K23ft+ReYOXi0Agb5FwJTh
	TMEZutkErxDHvwwmIfK9SiVEzMS+eMENx4h9wQzp2Rh3UYy6FgFMCCgxEVgqItBflUPZWMu53DsCj
	n25MH9naXd7hujM6B3O1AIL9cgT/lWTOYMC4et1AOMoL816PrlTn2e7p5LhkoNHDtlNMJNAueZ2um
	czt1FrzA==;
Received: from mail-ej1-x62d.google.com ([2a00:1450:4864:20::62d])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLR7-0000000CCF4-2Qup
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 12:27:22 +0000
Received: by mail-ej1-x62d.google.com with SMTP id a640c23a62f3a-c5235be7be9so228737666b.2
        for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 04:27:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028835; x=1798633635; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZK2x54kkO9YJsxptFdcPcGvZHoQOtzGah/DVIjxfymM=;
        b=wPW+FZoNnYD6H9XiMVGDEC0VgDi4qUThsJ/AycrkHKme9JaoWIMMkia0+cWvycJVbv
         TIQjY52RVwwZPY9bs3Svh1EHliNL4tUX22e1/CqcEKL70rLvAJQT2O9KLwmhKN2m1ERk
         vXUE36UWK545jvHhY2BTokuVBrqXKwstF+qRXSedg9WrBWqQj4MtgRpfcHT0+ZC1Oz55
         vyG330Th8YOt9UtiRcnmcNzJrfAEh0pZBKH+8f3CeWMDG+7Uhkywhmaq6jDjJX8418r/
         JKiH47wot08aWiv1vc5b677OLO1ybMJX0oUlZJQbuEnAgoL8qyRcNDtHiJtZB7l7hHcX
         C3hQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028835; x=1798633635;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZK2x54kkO9YJsxptFdcPcGvZHoQOtzGah/DVIjxfymM=;
        b=CUDalYGCw+6WZDbir9tR6a4VBYXpQm2kaeSBz+VdeH1vwEoRS+XvVUsTvYT+CUtTjY
         HUxcl2n/2od5FKed5dS2SiW7dTzNTpfUy5606SJOBtwWFTTaLuLUzjc4J0PQib2iLzLF
         sSsJfHfYd7ua5xjayJWrhM185Mm56bCF+49qNJ/oUNgbvsVFsr9phfhWoYbdQhh3vnYx
         RPI0JkFMY3vDXREBj7igfeZn0yyBJTQ5+E8XTsxql8YuY5UAUr5+4KrwNCqA7ZsrjBNJ
         GVj6AYGcmEgsHPVSww45qWxWTHJwxfvOmBSLLw2EP9QuYhRjoG13ME59Q5wa4Dyg7KDq
         Ck6w==
X-Forwarded-Encrypted: i=1; AL+hErEd8MrJ3ecoL+OsvqbC580fELRFKon9ttN0QxX58DvioHSQNw5DMOXop8WermuAFW4cSMmiGkY=@lists.infradead.org
X-Gm-Message-State: AB4q+uFu9eKgmaIbAO4JLSdoVaq6xJ5rBWIgUE71Ix2hXo0GOtC9NSLF
	+FunTn90lP9Vh54lPy8b7s6rAE+ygAU7L+LJW53tnE+wrDM4dFJSMepv4nsrzRlzVQ==
X-Gm-Gg: AZFdTZeF+iGYsWpa7rfJTdLZwu0gVXy1cDa14jmE5IKujcFRLxfvzHS+gemqVMwXK1A
	EuYVGFgGe7+qNeJLWPA7KdcJ7jJf1m9H+7hlS/2BT9cZ3A2RSB9BZLp4CSdC04cM2ZR2Q/MP7ur
	TO2OvfC0APx+9USlgY3vZEnEQfSM3RIoHmhroo3E0xJVLMIxRBDofopkM3tUuWdr3sX0xPYTJoS
	HXnEnessuecQfnQlhQOzNycFcwWA5WrirhdXV+pi+HKO0Y1KoF65TE9hKpE3Ggk51SjQst4pG94
	0EFPqwCpbNkO8PitqJCtSll3AtbJsP5ul5sSWicy1pDyGtndJRRx2c9w0jDEbis4KkX6MhKfe0+
	eVINvr1VmCETqK/+IHeVaIsg2zdfXDGnjbIIlZk4lVYoBowTtz2QTAlOIqlkLcgA65hfBJ3VzZW
	LuTy0nSc0uz5KiAEL94XOqPJT/ogrKzCbUuAARmBoQ15SIo8F2aEKSvafWScY0sunf9vrffdd9p
	9HEhUbAEAfPw2e5fSKlEEDSFxENRdu2hZkpQsvsU2DDQ/4WFtYE6Ab54bhPqyBPUvKbWeBWFnc3
	g6Fe5JciMKGWDegboy7TaLe/5mBzJHjHUVFRmehF3HaGESn059SNzFSyhbuWpE8c4yUuy6RINne
	ho0dFLkcFErxOva1SjDiZghdo8JCAFcXY5Ro9n0qUDKtJanKIU++ftlxz9yMX26FCIDsDQZB6WZ
	/i25IhpaoIBgInjXkQ6BmleAmokyCEaiMZUZ5yBAAG6BwjQPTwUSpNswNkpItSEM4b0LgzGMOwy
	NBrKwzifCmUl2bYN8Du8+EGz6WLtdEkHJTRlkRLj4o8J7+wSmp5IkKJYC4eOngiCfhhDzz5IsEl
	mS3lMPcl+xIw+L0l8hH4F6QsZMPSKWUyig==
X-Received: by 2002:a17:907:94c8:b0:c51:24eb:e5ed with SMTP id a640c23a62f3a-c59ea946c5bmr367565966b.42.1798028835136;
        Wed, 23 Dec 2026 04:27:15 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb4bcsm325925066b.25.2026.12.23.04.27.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:27:14 -0800 (PST)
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
Subject: [PATCH ath-next RESEND 09/12] wifi: ath11k: trace the whole packet log message
Date: Wed, 23 Dec 2026 13:26:59 +0100
Message-ID: <8dd298de668210e963e98745e82ca392f865e6fa.1798028779.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798028779.git.julius@bairaktaris.de>
References: <cover.1798028779.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_122720_776544_D7C9ECC5 
X-CRM114-Status: GOOD (  13.64  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An HTT packet log message is a 4-byte HTT header and then the packet log
header with the log. ath11k_htt_pktlog() looks for the packet log header
at the start of the message. What it takes for the size of the log is
the number of missed entries, so the trace event usually has no data.
When entries were missed it has that many bytes, which can be more than
the message holds.

Trace all that follows the HTT header, as ath10k does.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/debugfs.h | 10 ----------
 drivers/net/wireless/ath/ath11k/dp_rx.c   |  6 ++++--
 2 files changed, 4 insertions(+), 12 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/debugfs.h b/drivers/net/wireless/ath/ath11k/debugfs.h
index 859071938a655..d0b0b53c28ddb 100644
--- a/drivers/net/wireless/ath/ath11k/debugfs.h
+++ b/drivers/net/wireless/ath/ath11k/debugfs.h
@@ -88,16 +88,6 @@ struct debug_htt_stats_req {
 	u8 buf[];
 };
 
-struct ath_pktlog_hdr {
-	u16 flags;
-	u16 missed_cnt;
-	u16 log_type;
-	u16 size;
-	u32 timestamp;
-	u32 type_specific_data;
-	u8 payload[];
-};
-
 #define ATH11K_HTT_PEER_STATS_RESET BIT(16)
 
 #define ATH11K_HTT_STATS_BUF_SIZE (1024 * 512)
diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index c361472fd40a3..d3d812408b9cf 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -1616,10 +1616,12 @@ static int ath11k_htt_pull_ppdu_stats(struct ath11k_base *ab,
 static void ath11k_htt_pktlog(struct ath11k_base *ab, struct sk_buff *skb)
 {
 	struct htt_pktlog_msg *data = (struct htt_pktlog_msg *)skb->data;
-	struct ath_pktlog_hdr *hdr = (struct ath_pktlog_hdr *)data;
 	struct ath11k *ar;
 	u8 pdev_id;
 
+	if (skb->len < sizeof(*data))
+		return;
+
 	pdev_id = FIELD_GET(HTT_T2H_PPDU_STATS_INFO_PDEV_ID, data->hdr);
 
 	rcu_read_lock();
@@ -1630,7 +1632,7 @@ static void ath11k_htt_pktlog(struct ath11k_base *ab, struct sk_buff *skb)
 		goto out;
 	}
 
-	trace_ath11k_htt_pktlog(ar, data->payload, hdr->size,
+	trace_ath11k_htt_pktlog(ar, data->payload, skb->len - sizeof(*data),
 				ar->ab->pktlog_defs_checksum);
 
 out:
-- 
2.53.0


