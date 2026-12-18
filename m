Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23C5D606A69D
	for <ath11k@archiver.kernel.org>; Fri, 18 Dec 2026 11:52:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0n1HtSid;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ASHwbqyJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=LiDpGL3OnSCOULuA5Yhtqo1v4xl7LC+dMaXWDhDkiOY=; b=0n1HtSidw9oeNFwnmGjOBntgdb
	r/oHq93msFctbA81XnGJkcqoigswtFla9HVh3mZPwXHc0ET7nvi9BWQEBmT0dV6MVAToOriRaXkqJ
	/vUoPDSbZp1hAgebUiFdqiAJ+LjwgtVa/gIIcqHqhSuRRElZmFltsKn2dQgLP2AVCPkHIm5KfSFij
	qtDd1cOiMFWI3XVaJSm1V7sWKdyieHT4mtVkodWDkAzNkGJj6Cftlzl6Ol8UcZoMuvJJDTr5+S82W
	baSoKY+x6oQSz0nINdQ1moyaet3znaHhSFeAted7hZSC5Mh2UBPDcK973pz9l1OjERJdHPyQWUUqN
	N3H/VQ8w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWW8-00000002GjF-37cO;
	Fri, 18 Dec 2026 11:52:56 +0000
Received: from mail-ej1-x62b.google.com ([2a00:1450:4864:20::62b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWW5-00000002Gh4-331F
	for ath11k@lists.infradead.org;
	Fri, 18 Dec 2026 11:52:55 +0000
Received: by mail-ej1-x62b.google.com with SMTP id a640c23a62f3a-c5198302d38so300760266b.0
        for <ath11k@lists.infradead.org>; Fri, 18 Dec 2026 03:52:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797594772; x=1798199572; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LiDpGL3OnSCOULuA5Yhtqo1v4xl7LC+dMaXWDhDkiOY=;
        b=ASHwbqyJ+uqQDlisSrxonmJVZKEseMEBBShV11xV2YYbREeuC/W6qybh/tyEPSv3oO
         9jId660tsTHge3YZ9msWnwxXhYVxADNgZ+PSzxYrZ3IdkF1sp8acsSF4WL8TGgX4cwun
         OXQl69ZZPfcSGeo8j/2PoNl5ytGBiu8d3hDh45JKL2ILNol31V7bdoO8Yh+rIuQMKsXO
         3ntRSzHrbZN9BmL3cf0ERuU1TDbtCwzF23QD3p/5KeaPX2IAEFq8kbZuK2VU1owtWc4Q
         qDyBGOS7g4NBZvX6q9K1abPCTMVKdN5ft11t0XJDZ6rJ1Vxg9kZ3i4hJyfIhPkg/aekm
         KP/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594772; x=1798199572;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LiDpGL3OnSCOULuA5Yhtqo1v4xl7LC+dMaXWDhDkiOY=;
        b=Bm3pNiULH7tJsgaXo7FL6dN3LrgPv3RxtmL8zfluG6qVsZz9MnXilQkZlfu7Ntwh5k
         9z+3qp18qD2LegdHYKGjfziBszBtOoFMIlGs37smIWN38Lpv41QcNAE0W+YeBk7c9bX+
         DgC5arzkLJJY4a34016U69L9Ra22xQOo86MmBykYU5/wd+0eQcLojNUa8F9m8JUgWtKI
         wXvF+rcj0ZChx9yYudcJ62YwEa3xGjoF9PX9BGJ8y7ktxA+zfG/zRj4Kr8NahZeUK1Tk
         O1VtWW5fniZbAPTmqi8tPx1sn3Cd0wpRaKSwpJlEl6d287EAnYCVOf10gc69EPRI21DU
         A/ag==
X-Forwarded-Encrypted: i=1; AL+hErEqpHH7EJAMNYksqhE3c7V8VtmkMEo+Z89jA2FqJtQznvLtDsLPDuarjuvkdRNdJtb81Bt7EDw=@lists.infradead.org
X-Gm-Message-State: AB4q+uGCX6OljuiBM6J4nf6klNzzSIeYh3F5Oa4WiJhCBTyTTpz+5bjG
	fRoRmIN8FqrAENbdQhDJ/kxb7/zvIoh2hZIthKYsblouvtj2TUiaOxWdj7AalsznnA==
X-Gm-Gg: AZFdTZcTGrTyvfgr89mKT0srCKiLddyaO0v2BuJPqrlVOoM0mdn53WvkZXjGlVCJeNW
	MF6qE8IXX8LPd6WqF+PgJ7VEgNFAL65o4hEhlU8s3QGvvOUVAZqkf/91emRByFiEgO0RrcwrAAb
	YhiPktJ7Dy2YKg+3+ftyJEqZi/JF7lPRpv5twKgcufaIw6mTWYqKF6FtNa2FEVygdSLTHJdX8S3
	9ySf/ofB2M+qKfLVMVRca9egJXAMFVo/PoW0uVN/bxhAXA4tBWPGFupqD7lH+SDuPbvITLhYwDD
	QmiNZxgKHORWQ1jhh7fr21jQ+ATGUvXF5o2A64Fa8heMGy87gKdjAc2rr20Qc+Wnh3Sq8WoTF4S
	F4asfZ/CGU4NJXBCJ5SCCYeQXi/EtX/2sEekKZMjabjp25XVJJ9npL9XWNW05flVX1QDomThi6D
	U8Pl7w35GPNh8j8m82cFV162niT2VaBkKbR7speoIMIZPTqvxusxfGH9H5Kc7lvPflBdGrHJ9iY
	fnRP5Sgq/TNHExr5ZYg6qwMDDU/d4LBAMlEQXZZOwg6XNSdLw/1g2MXxjpr1121IY3xekgwZrXJ
	JfLc4fKp9Bf5lBCbouZZoizu1HFHIhZywhoZ+U/bgnClZX+ahkyLUU3IPA5h8mRSXTUrsyWO2jy
	wIVTiT49OLCOUTIMHU0CyyErYYcG22Fn4NOyosz+6EhZLPYx2mO+WEZa0WkjKcGdQ3wxdfhblwC
	TAnIw8DXDDyXo2VqPjZ93tvC37AyX2Afh++dfqYfG+rtCeINU5wUYtgmcSM44W08oNL8Te8mw/J
	W3Jx7SGaeEZZJrMbez+jwXMidEGzZ+zhJN/Et6guBN/2xTcGYbckRKwTZwLMcf0KZrc5y/5zWuv
	g/0CA811609c5kezdA2v+37bSakH2RmFTg4=
X-Received: by 2002:a17:907:3d12:b0:c55:53cc:a873 with SMTP id a640c23a62f3a-c56a37606cdmr406727266b.38.1797594771586;
        Fri, 18 Dec 2026 03:52:51 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c598ad56247sm9857366b.37.2026.12.18.03.52.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:52:51 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	John Crispin <john@phrozen.org>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sowmiya Sree Elavalagan <quic_ssreeela@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Govindaraj Saminathan <quic_gsamin@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Vitor Soares <vitor.soares@toradex.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>
Subject: [PATCH ath-next 0/8] wifi: ath11k, ath12k: TX completion and peer lifetime fixes
Date: Fri, 18 Dec 2026 12:52:43 +0100
Message-ID: <20261218115251.1475297-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_035253_804490_B46E3BD2 
X-CRM114-Status: UNSURE (   9.46  )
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

TX completion and peer lifetime fixes for ath11k, and the ath12k
siblings of two of them, found by an LLM review (Claude) of the code.
The ath11k ones were first part of the RX fixes series [1] and are sent
apart because of its size.

1/8: the MAC id of a TX completion indexes ab->pdevs[] without a bound
check; the radio is taken from the frame instead. 2/8 and 7/8: an entry
on a TX completion ring that neither the TQM nor the firmware released
is taken for the completion of the frame its cookie names. 3/8 and
8/8: the TX buffer of an HTT completion with an unknown status is
leaked. These act on values the hardware or firmware supplies; no
released firmware is known to deliver them.

4/8: the RX and TX completion paths can still use a station mac80211
frees right after the driver's NONE to NOTEXIST transition. 5/8: a
station whose vdev start fails keeps its data path state. 6/8: a peer
unmap event for a peer the host has not deleted frees the peer while
it is still in use.

I used Claude (Anthropic) to help write these patches.

[1] https://lore.kernel.org/r/20261128172220.922376-1-julius@bairaktaris.de

Julius Bairaktaris (8):
  wifi: ath11k: take the radio of a TX completion from the frame
  wifi: ath11k: skip a TX completion entry the TQM or firmware did not
    release
  wifi: ath11k: free the TX buffer of an unknown HTT completion status
  wifi: ath11k: wait for the data path before a station is freed
  wifi: ath11k: clean up the data path of a station whose vdev start
    fails
  wifi: ath11k: keep a peer the host has not deleted on a peer unmap
  wifi: ath12k: skip a TX completion entry the TQM or firmware did not
    release
  wifi: ath12k: free the TX buffer of an unknown HTT completion status

 drivers/net/wireless/ath/ath11k/dp_tx.c       | 29 +++++++++++--------
 drivers/net/wireless/ath/ath11k/mac.c         | 11 ++++++-
 drivers/net/wireless/ath/ath11k/peer.c        | 10 +++++++
 drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c | 10 +++++++
 4 files changed, 47 insertions(+), 13 deletions(-)


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.53.0


