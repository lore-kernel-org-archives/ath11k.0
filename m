Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FA11606A31F
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 12:27:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gk60waE4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=vOna9M3P;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=kPDVXX4+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SKfTChk1emG2tN/GBP5AEaIEPLCFu/NPq3p37P2+oz8=; b=gk60waE4H4R9oA
	VB2xFUe4N/vTYghGxlojZr6+T+FDhv9FfoSlSfx9mdUC+EMRvJZiLcOsFMAMlnFvoXGCKO7ib42/E
	r4KBMfYOlslhqSEuHroRRvcniJcNbi1/F5PnxhVb4kWudGocnFdPvrVgKCs3yRy4f+gdLBnN9BSC3
	Uh2CDPHz5g3cul+VHJRpXIVcHeQIGQDGIwwxqNeFRCBwsNhyQCEEBM4A592bJeq/+wuopR/d/iFKu
	RwGJd74sOPXCp37C3mtZ8GgfhMWM8g4ads1sb70iHfLyrKwzjX+gDVeC1D1kytmXoLhTzxTgjseyi
	E7KScHCBxo2mOC9AmiqA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLRk-0000000DEuX-1lDv;
	Wed, 23 Dec 2026 12:27:56 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLRS-0000000DEAH-2za5
	for ath11k@bombadil.infradead.org;
	Wed, 23 Dec 2026 12:27:38 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=SKfTChk1emG2tN/GBP5AEaIEPLCFu/NPq3p37P2+oz8=; b=vOna9M3Pk3kbnuFF1XfEZpTENy
	lSoaoDOKAkUM02fokvJZYS14z8dLpbwGxCmyk+I8AeVjiEl3wDf5Z7GwSKqzhynhecq7kN/Ocozr3
	xLQSiw5+h3b06r+Fy7IDb468FOqOMVayCUuYDbcRylArSqMB9vNlLugkYd1y27kphX+Iic3jEUs6e
	sryLQVz8a9gKMkXXcelK+Eeu8vwGm+v54z5Suw3bI6PfNJZjDjWmm0Iwiim9XxHFc7CMs0RJhItvR
	37HGNfzPijTXp0AoWoX5MC2JnYknDUb91voxqcE85kgugdyVMMfMoETBCe7PKa8DHFDBU0VbccYTr
	vEqnVfWQ==;
Received: from mail-ej1-x62a.google.com ([2a00:1450:4864:20::62a])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLRA-00000008Aac-2I9U
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 12:27:36 +0000
Received: by mail-ej1-x62a.google.com with SMTP id a640c23a62f3a-c598e30a5a8so269956066b.2
        for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 04:27:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028837; x=1798633637; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SKfTChk1emG2tN/GBP5AEaIEPLCFu/NPq3p37P2+oz8=;
        b=kPDVXX4+hYthAXVwzIa50RxP7vw6RKQIAJyf3dl8rnucI2Zg+ChtG6/Ddxugr+3YxX
         PSfN6E30V3YvtDImdBw+vQYAFUUkLh7OiBOAex5YgPbGd5cP/gYEDMWL18tLheSqgR1G
         yt/NKHVOwuuAxgG2NVWh9F23gqoSk62iL1RCxNlccxRT1qymr7x0vWXNPpKm+3zdwyFh
         w2DiRLFWS8pbTgbEZS190FCs1PbRI1rFZZIT3PDitlfiAE0mifdB1XNDGs57/R8TDC8T
         V0V0MvV8JwjluP66kNHRAjIh1QUSSN8NyJXS1xmMdx/qxzBY7H/gyhNFku1odUcFswVn
         Xn3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028837; x=1798633637;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SKfTChk1emG2tN/GBP5AEaIEPLCFu/NPq3p37P2+oz8=;
        b=EV3stMLj3JXUblP7Pub7T2ELe2TzWelJlvoklYdX3KWQwn0vjSce/lYXZjQ4Qiqyjg
         f3Mf10xO7UpFjRl7VcP/1kawZBWz6nwSi57Uj89fBngssPSr/GgUTRBhoXz8n7L4V+WA
         eQdvBpHO0H4+SdCVaCuR/qImb4GbyH2QySbpbwUqkj6aeJF58yve12h0cdoNy8EFecBy
         MLOMKmKDMBxb99xgAMMe7IKWqykfgjbRQ2JsWhJuWlT2ZmdHeB9TUDnCnmTdQ1zoK6RQ
         QMmL9oDFeAursY5S7unvxCux9RG1nkwr1t/TWOtXzVI9S/MsFlksFfhQeSOX4gHiU3Dn
         tBgg==
X-Forwarded-Encrypted: i=1; AL+hErFTEpfKeoi98L/jaNHyB9tiBQFu98kldwBR5KneDa3SwEBzLUmDIp/iqACIyqi/SEWPMwPEsI4=@lists.infradead.org
X-Gm-Message-State: AB4q+uGuKFT6upnErYiNVuAfbbUYBfVsBIs2EJBW5074sIoeY8Yr1QMj
	+p0cRTDkFuCmTMmZSn9woWTwpgaTjXXGfuSSEjePmxHUh1SJGjpIDiRRvwXMRWOOqA==
X-Gm-Gg: AZFdTZcOj2xOZgI0utLmk3rJdz3CgqPwDp8qD2NgFSe+E4vjB/6IErD0z6K4fCsbcY7
	pUSBAW+TfylD0s55I4sNqQvAAl7Sij/lx3TAOB5hi0V0+USqAHP8YZ1tFnjqjSYlLne7oVc9Zfx
	6F1DUu0ald+WeSYs2Y7pGUrArvKlsuyCpipH2kwiaK+Os2G349Oz40vvuAtxTvFb+aRbqAJ/Vy4
	YRjFenHscPP55LUK4oNSaCkacL6WTJNnUt056NRw100ubFw7sInVZHi5jPmlrQtW+52KbsuW8ea
	/E7+FNSv4IB3QgysrP2syLGY7dO65RRU9bstrTm9fBuor+7bigaPVCIAP9hxEeTJ1OMFh5Hngns
	1YGu7EuD2K5i6/0YmkIy8Zs95cfduprtYE86Mx/V8jaNO/2b+q5bsfq8wH0zvgDsASxn24+ECTv
	kqoLWOhdLK/6RLYnKMXIoFup0rEK0RigthBRMM9U5MapQxbJ4+UaavBKS4Z5zNAXSmWMS0B2QCt
	qptXgukIKCt/URuxSxtO0P9G+4wM3+BkfGkC/ZCqjfwzHnnjcnw/SkQzKomSYyEoIusNqVhJtvB
	U1MBKh7VlDXzZQ966yh6bViHjDV+mjhP4+vTTunm1ess5EgwZaqcDkcWj5MvZBkIsIOVblQN+EH
	+usvebokN991/XbyiRxLA5aXWqXsGjOOK7NC0cyt+d70kcxcHRmpNMH9OI+P+nY5b8TPVjMCgUg
	VvX6rIAZyAo7IaYGI0pNNQIDlLOqfaIbbbOyspTfoKi6Y+elOLDn3SURrmNa3jcJACbtJd6wx+Q
	2XNzxXXVhHh7oICXhm0B/UJ4JNqpSzHEu92lHUNOmSbxqDmyskfx0RU5vszYp+KSnJh4yruggFx
	hZtSQOBgFCuCDjVY7YM0do1IFPyMeu5Zh0s=
X-Received: by 2002:a17:907:d9f:b0:c4d:28ba:f221 with SMTP id a640c23a62f3a-c59ea82ef8dmr342852866b.42.1798028837245;
        Wed, 23 Dec 2026 04:27:17 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb4bcsm325925066b.25.2026.12.23.04.27.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:27:16 -0800 (PST)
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
Subject: [PATCH ath-next RESEND 11/12] wifi: ath11k: print vdev and parameter in the right order
Date: Wed, 23 Dec 2026 13:27:01 +0100
Message-ID: <a57a2abcde38f7c39aedaf03ea598813a98e12a5.1798028779.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798028779.git.julius@bairaktaris.de>
References: <cover.1798028779.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_122722_371591_F0B593C0 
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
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


