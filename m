Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C52B606A31A
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 12:27:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pLqY6ox6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=W70fkOA5;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=FrE0z/QW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SKfTChk1emG2tN/GBP5AEaIEPLCFu/NPq3p37P2+oz8=; b=pLqY6ox6vtKsSM
	vjzbB0CJuiSFyrLlUnMiqwTyNfFPUIOkBcpQFM7FnGqk8OWzInBnEqRs1FL+K/BIiCBI1V9HUcsXM
	K6EzxWEN8wo4QnsIxH6fRv+nv/ZzZkPGfTPlfQerdw1S7FiSaR7O8U1kYGahkCe5NrUsJDSNy63rH
	4iLa6iREbkkBNe6+mi+fr6ZZmlh5WNfw1QLrThfyTBBYeUmhiJcxvvZgb/dgmcm/5plxWD7q+Ix8d
	JqWSniFd2dnZQBXdg6H5D03LpmWHRn51FVUaKYYIonjX8PeOLPC51Z5FRZhthc3beGlhBJzWv6YQ6
	fIKiyMjaa9wZj81omOvg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLRR-0000000DEC3-2S4S;
	Wed, 23 Dec 2026 12:27:37 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLRC-0000000DDmV-2xKK
	for ath11k@bombadil.infradead.org;
	Wed, 23 Dec 2026 12:27:22 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=SKfTChk1emG2tN/GBP5AEaIEPLCFu/NPq3p37P2+oz8=; b=W70fkOA5LAPgIhnEYQH340zqUr
	hYPxjvMUzQdR/itRsa01gN8bNv8zhGAMKI20aVzZ/WwrIhmRWfe6AwPk/JY/WeuPO/mrkcFNf7uUG
	0DEzZDVjlwmaWd0FFvndISoiWeSOgsyWGwi74qoiiq0wcuVQGGgqKy3/kQzYToOIX0M8XJ7FNotuA
	UqtG2kETyYATEmBR0b/yQxDCL4g2rgD9P/3+sLYeKS/DlLBZb9dFlst0ZNu45CQKeWzhXEYPlt7uY
	i5hdmJdYbuQpmRTwHTYzN3rDHgf3nZXH1kh1BQV2E4lZJ26USmzIvbjbNbIcdrnD3OinFiqZTIczj
	DoH46HkQ==;
Received: from mail-lj1-x22c.google.com ([2a00:1450:4864:20::22c])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLR4-0000000CCE7-18Nn
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 12:27:17 +0000
Received: by mail-lj1-x22c.google.com with SMTP id 38308e7fff4ca-3c3a4fd233bso5703561fa.3
        for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 04:27:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028832; x=1798633632; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SKfTChk1emG2tN/GBP5AEaIEPLCFu/NPq3p37P2+oz8=;
        b=FrE0z/QWgdOw5WGL4QzJOVLyMt8TS/iZG7EUCOXtyD2jtOWZPiYMpvKvYmsyTuS2Qf
         Q1JvJcvUrhXn/J33fvSJM45hqxAkhCzFdOrP0RIB7+0gJ8o45OUydUYEpp3l68qWdpA4
         /z8QLDEjvZpm39aImZA7nyfp3pJ5oRWbhWMwnOCfbT+xywdXsqUvXCf3YN/qS674u5SE
         W3VEyhT/SZqKNwa8aF6IOBUgy7TsuKKfWLkbgYd+Ux/AHsDMJY65XrNdQCq2OJmAOZ8y
         qUipGAOMkZhQUwmHOWEtdy/dbtpZJSskanpP7YewR5dm5a7VUZaRYAopIRcK3zJMYF69
         CbuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028832; x=1798633632;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SKfTChk1emG2tN/GBP5AEaIEPLCFu/NPq3p37P2+oz8=;
        b=LWn0UNGn34UUaf+7OqWKEx2V3VTvCi6e5s5aYYjPZXf4mlSOeoilGg+VQVsATcIEMf
         bHTviYh0pnm4MASPYpYi9eqAZNEaYrg+ygKf8UeyGjZMMjQSGOv704SJgSX4SGPLKSRn
         otx2+YDnrkXz1hyjjENp+vsJc4S35iSRnO/xva/D19+ftRx4TrhnXbnNdG3euk66sWG0
         TmrRV3rnjbSuUcrhqj1TXaGBCASQAFGAVGuPbvpevh+0gofGFkzqbPX7L3G5N5LBubd+
         aMR0LnaaomdExRQBp83yPgH/HFupN0wm1bIydAKZehfUSIGmXrIVqekQUmwTRUaL1Mb8
         R3Fg==
X-Forwarded-Encrypted: i=1; AL+hErH0cL4aRzh6AxsV9i4DNvNnHzhqSpnHkbiroWTL3ePDtqmhG75OfYko4xtj9smt+cgWKSaz6aE=@lists.infradead.org
X-Gm-Message-State: AB4q+uFOE2/SqyeDuKXhO0/BrjWopwwT01W40/yZ9dTQICaPG1Zls8dB
	SAs4wpz2Kawzm0fzVcOAan6OmZ5uE1TL6+upzptY6lj3uKFaydncNQkxK6TxIDFohSKX7lQqQEr
	NzszIW7pT
X-Gm-Gg: AZFdTZdSyrr5LJxQhcx+2Cksf3smH8qp5vSwvIQGa2MUXo/uP6RdYPiHN5E+s2QINrN
	zkfSjQEDbtJfuxZXj0qWJOAdZM4Dc4fmYfxhhNKGllr56pW0tz0hp6DQqK17iwbpHetgJiTMPPo
	4d464AZO7fT+S5KfekViQfpTVnIdsc/CiNPn2IzrCvbU3AWP9AlQfsBTIS6+S0ww5kVgq0NUrCu
	ZpfCR1zPZ3CEOvcL7pUe0pvx+g1I71MoGlDOTiELK/mTahOHOwb9lmTDB4dOuEZasie8GozWEfM
	MBw1uS7avf55g46jFmNKg50le1NodYpIUYRJfT4ieI0e0c4wJV4UyU6Arw1u7ES6exESnqgdvuF
	ZDS5PAe1oILW0Urz3+nDT56XP1R4xyJ5RYrA5SJzEyTdcag5N4CmkmKBGQqlGxTgFHNDjJ4ezZ0
	Eehwc7P9HkjHRx9cFCNOUTfkfD8kOP3aYlXsr6lQnRNC0I0NgIUpu4kP3wTselPpCpr1YuYBU+e
	BSy5Gv45YzPae/5X1RkAGyFkiViS0y0KF5U+EWiNiY7sHKLzDcJS+kplEWyxeLNuIhu/jI0zYcb
	38djV/JyK/OXeIz2nefUrciikso8zJU9m2HxeQ73SbX/N52OMgGraudZfMU1nGI54bk9VOB/9Ad
	B7x9hrspBXvug1boC1XPJWQWXILTkyY1rL9paFG9o58ovod7l847Us1L5xJ+KLTeBUoBLuRezBt
	JtFsgYkrEbo5pwktqdK5rFaDOUxMLAKbnYolTXLV5bzMtNlGZTWPZFEqaBjX/s9oXykF4ZO50Po
	GI4oLIh1pyMkjPTs27yt+HmeLxNTl4HfubWFy00hG4YYNy04LxwjA4a21pBpL6y3TCmOcGyd/AZ
	c1OtDTqZdR9PJ22U3J0UCHe9taDsqp2+JQ==
X-Received: by 2002:a17:907:85a0:b0:c50:6bfa:3235 with SMTP id a640c23a62f3a-c59ea82dbb0mr441559266b.45.1798028528161;
        Wed, 23 Dec 2026 04:22:08 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de1bsm323884666b.81.2026.12.23.04.22.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:22:07 -0800 (PST)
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
Subject: [PATCH ath-next 11/12] wifi: ath11k: print vdev and parameter in the right order
Date: Wed, 23 Dec 2026 13:21:51 +0100
Message-ID: <a57a2abcde38f7c39aedaf03ea598813a98e12a5.1798009677.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798009677.git.julius@bairaktaris.de>
References: <cover.1798009677.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_122714_771798_7BDB211F 
X-CRM114-Status: UNSURE (   9.83  )
X-CRM114-Notice: Please train this message.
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

The debug message of ath11k_set_vdev_param_to_all_vifs() prints the
parameter number as vdev and the vdev as parameter.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/mac.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 74e552149bcdb..e89b915a06d7f 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -8584,7 +8584,7 @@ ath11k_set_vdev_param_to_all_vifs(struct ath11k *ar, int param, u32 value)
 	mutex_lock(&ar->conf_mutex);
 	list_for_each_entry(arvif, &ar->arvifs, list) {
 		ath11k_dbg(ar->ab, ATH11K_DBG_MAC, "setting mac vdev %d param %d value %d\n",
-			   param, arvif->vdev_id, value);
+			   arvif->vdev_id, param, value);
 
 		ret = ath11k_wmi_vdev_set_param_cmd(ar, arvif->vdev_id,
 						    param, value);
-- 
2.53.0


