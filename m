Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF8BD606A31A
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 06:39:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z2SZoHkc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=l2yJNFkr;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=zICQrgXY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VGugSq6W8afQCHKLt662nMB7UnSs09QVwSOapwsZWXQ=; b=z2SZoHkcaZZ3my
	r06I72nWq2TPOLNCdA9mNb7egPQ7chmERDRfhQDc/2IE/3KGSkA/6CRIvUnEGVNdsyMI39zYc/qVQ
	x2UVlPsVkSbor0sl6DXCxCeKe5xCN3BWsrWpdo9ELa2k9on4d14UP9/pP3WijWz6LcJYUJ5vO4dNW
	XXjF6D42shKXFPvQB6q4CcaX8opHudYYRmhSirmvqylc1DusYRXnCXRGLmMc53eC6QjJya4IBg+bh
	PTilhFloXlOl9y2j/Tu3Ia2tQSLbZ/+I0va3EYejfJuGndCN/NIpARVr0sJTSfDrad0nCd7eA8fr9
	PWleox9DKWHBSgOHc1Rg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgG0B-0000000CcUQ-1I5J;
	Wed, 23 Dec 2026 06:39:07 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgG07-0000000CcSj-314e
	for ath11k@bombadil.infradead.org;
	Wed, 23 Dec 2026 06:39:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=VGugSq6W8afQCHKLt662nMB7UnSs09QVwSOapwsZWXQ=; b=l2yJNFkrLs4FRBLMLXp4jp8UhW
	2EUiSqHV6TN5kvSBDDtVVwVXmBi0gUhdSPnbuZsK/CMNlvqADdoPaQpQx6RGf228hVkWIt5oODQ0+
	3MJpkMAj5Acogk8Ds+tkT/O87vRo/dyPGjyjPuGISxRZ4Nb09AksEj5VLR5x/ugw/aK64rUi33FcP
	5bKKOS0IQ2LOPz08pBUBiLCAEa0avPPKN3WhMHeosbQR1+Bjn3zTXfsSWKD/QEzzMfdOYbEMq3pUR
	upZ9aPF8c853ggaE7FETjhQBi07JtPyHNaAKffW0GDuPMW0AFAb/tHaD7e/iYEA6i3j1BrFOv6Sll
	660Vodmw==;
Received: from mail-ed1-x529.google.com ([2a00:1450:4864:20::529])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgFyy-0000000ByDo-0vKB
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 06:39:02 +0000
Received: by mail-ed1-x529.google.com with SMTP id 4fb4d7f45d1cf-6d1cbe8fcc8so2063641a12.2
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 22:37:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798007870; x=1798612670; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VGugSq6W8afQCHKLt662nMB7UnSs09QVwSOapwsZWXQ=;
        b=zICQrgXYGCwBuhypR1v1KlpaBM8wGiw2JXEcG1NuHfmoqBiV5n1M+F2tcvP1gsn0cN
         sZYNnBkbQJVCO5515lDS38NaBV2nsU70D6ySOeSC5OYrrjcLHL8OdSmKX+T1b25b9Bzm
         Q43oHPnJQTsdSDtUG/Yfv94EogLN+CXopEo5dKzKp+8iqbrGLQbkHA2Vo5UlL6Icytvc
         Dxx/tDf8UKwUqQq/yAE1qaI5hKfGuhRKq4k2h8Gd/FRnOCAFA0wtrScbcnWfxRcMrsow
         mZhR+BVcsE2O3Dw/pNFGGLxbL6jG9vx5qxq94NxYXlFUJoY9na5Rvr8dJxRsccUS0JLe
         SP2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798007870; x=1798612670;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VGugSq6W8afQCHKLt662nMB7UnSs09QVwSOapwsZWXQ=;
        b=ugi1gkIJPMJCmDg/tCRIC6i85dCyBnx7Uf5aQmgVb4RfHuWyOhHci838O7ESznY0to
         YHSNV2ANS4IRhRwoJgBPmwxMPN2d2fepVKsLrbeNxQIC+LgukVz5pT0EmLUJsXMeEVDz
         paiECRngJ11q3kTBKLC/7WPUyzrJXer4F5cXD28IT5aS5/4InK7AeJmJO1diECBYz/IO
         9GZVcb+h3xv0+FrSlDq5VWLe1QQRSk24ynNzmPTAfdCwvPUzlq+qOPRgU6dvg2lCnvqs
         gXJkQbh/oV0dVPFBE2bXeFssdLWmZrLsFHBdbDnK+mMridYtejV9nDFBtPGE9xVslP62
         H2Wg==
X-Forwarded-Encrypted: i=1; AL+hErEk/dz4x6sE4eluEJhlyl9+kZPZCJmlVeXu8Zf8ED+llHsAk+vDk6PhWUMHMBH9a7zY7WCvc48=@lists.infradead.org
X-Gm-Message-State: AB4q+uFa0RQ7vPUjCIgrLE0ghDRWz8uQzdS6Xty8fHSeKW+6n7w+L2dm
	CH6PyiG4GqE3jd0+ZqXeILqIDn4SELdDsOyExOD5gFiiCZ4f7/vr5/pmgOVaDtrIng==
X-Gm-Gg: AZFdTZef3NyrZR8e7HYq5nTZRXgav4dHznjVLP5oQVNEWLwCfL5U+8BDmWqnXxgo1G2
	T/IvAa1ZFeZihiZ0vLOexG8RnAXBrR9ntl0GDEjg/pWPTClpoDQ172dPlf3LnT5yjQGr3NRJOV2
	oyx0IsPN0Q+4UWNSI5WfuvKf9te6TF1gXUVXrNwrn3HC2GFjb9VNN3W7Ypde9ZgUSgvlJQgXz1c
	AH6pSkCRkWyC7JW9xFxP0wEL+8zl3V7eSs5HoDFgaNijBue6cG9Wot3B5rsVveo8YV8KrVx9mYk
	9k6oUl6ROsdRIdGCLelB0VO5SsxUzQgNEu4gDHsrMaK2Xxiuut+cDMhi+0c32pki7iln8ylJGwy
	0L0z8aUx5yfs/rN4FmJDCzricEmmWuZjEn0Qt1iAoy6rhCNoqzfE2a/B6A6dt93+sC1YTw9OHxy
	yq5BDVFxOECVMTqm8qlncy77qzuPiTHFzY79g+RsRvWsS3utmcVuzjstBvTNk/2M8hXbhp/BVQM
	f0IidFgdN3YSP8GgPbiGnUPiO+0NnRXBjPka1rcWiUcUV0lwtwbvPCy5fHajcXdt77EW1YIiLB4
	lrwXoXe7tAu5WNG5lC5kjKTb94fv1noijtyQ9GFP5chjWj0M7VYumzAXT6rQvadAjljaD0k3Brc
	bnTATd2YxHRF7b273nK8uZohqYh8QI2eZD/5JO1PefgeONLji7E0llB8ob9KbAhtQ7uRohHZqft
	dxoA+//WsH/NHsZ33CnNcxEagr//eOcJCXwM5da0FmG/bY6MR4o/oWdIApOwk/QbbYf427VE3OZ
	kCEJTymdWD6DsnQnjvFb61oeoVUL5E4OVgh+guPcEqJI4nhMx3KIbW5E5H+lfXvh9BQCdWYt7gN
	V+m9T/QvUJDRY/AI1LEsUEih/ugRtOB3lw==
X-Received: by 2002:a05:6402:210a:b0:6d4:8a7d:ab72 with SMTP id 4fb4d7f45d1cf-6d48a7dad6amr740953a12.36.1798007869917;
        Tue, 22 Dec 2026 22:37:49 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2b6931892sm1447816a12.12.2026.12.22.22.37.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:37:48 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Kalle Valo <kvalo@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	John Crispin <john@phrozen.org>
Subject: [PATCH ath-next 3/5] wifi: ath11k: drop an EAPOL frame behind the first MSDU of an A-MSDU
Date: Wed, 23 Dec 2026 07:37:37 +0100
Message-ID: <48fc80081f4b4067a6b87178bb059cf4a80ee1c2.1798007841.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798007841.git.julius@bairaktaris.de>
References: <cover.1798007841.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_063838_846670_B5C45EC4 
X-CRM114-Status: GOOD (  11.82  )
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

With Ethernet decap ath11k gives an EAPOL frame its 802.11 header back.
It takes the header from the RX descriptor, but only the descriptor of
the first MSDU of an A-MSDU holds it. The others have the A-MSDU subframe
header in its place, and mac80211 gets a frame whose 802.11 header is made
of the addresses and the payload the sender put there.

Drop such a frame.

Fixes: 2167fa606c0f ("ath11k: Add support for RX decapsulation offload")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 6008629ffe6a7..429a3deda054c 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -2256,6 +2256,10 @@ static int ath11k_dp_rx_h_undecap(struct ath11k *ar, struct sk_buff *msdu,
 
 		/* mac80211 allows fast path only for authorized STA */
 		if (ehdr->h_proto == cpu_to_be16(ETH_P_PAE)) {
+			/* The descriptor has no 802.11 header to put back */
+			if (!ATH11K_SKB_RXCB(msdu)->is_first_msdu)
+				return -EINVAL;
+
 			ATH11K_SKB_RXCB(msdu)->is_eapol = true;
 			ath11k_dp_rx_h_undecap_eth(ar, msdu, first_hdr,
 						   enctype, status);
-- 
2.53.0


