Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D650D606A333
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 12:27:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CyTvCTTX;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ZJ4JCBT3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ROlt/dLZTycQs6lQmnqU5s1nomkwFp6MPyNv19O2Y4k=; b=CyTvCTTXUXLeUk
	nMX1J1PbwOz1gH5EwGqjb5KG7pCZnHfUhEmTLZvonmAmmoH9QCzvqghfF80FA9mimVSW1BCts+pMu
	lEPC4hdiX2HP4dLaXW1hxoxJwrVr9lgaL1FWqbFRyozckdB0yzqWUw093EVCHm/JTNt4uW0JgIcSY
	BWQY0TBIfH7AbGu1NbNzEr4Hc9SqBDizqy+9OtxJ4L1zQT9fR0hNL/bJgQ8XUKBzDiArw8P1+lipp
	r0pCNm1k7iWHp1ESSwL2rTct0uk+ZIf8zhdE8NbLj9lOb6lM1ZRf/CvYZUfWNKrUeUP8KVnopGP32
	/VMOnuSGc4B0iKnRiK9Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLRd-0000000DEbs-1Ajn;
	Wed, 23 Dec 2026 12:27:49 +0000
Received: from mail-ej1-f52.google.com ([209.85.218.52])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLRA-0000000DDje-2E3q
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 12:27:28 +0000
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5552e47aa3so252115266b.3
        for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 04:27:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028838; x=1798633638; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ROlt/dLZTycQs6lQmnqU5s1nomkwFp6MPyNv19O2Y4k=;
        b=ZJ4JCBT3osk5WzQfL18yaWRDqNabbkKES7I2ix4LUP/T5keegYFXfwwE/Gm9y0Ycmj
         yTQT8bKROLCZU/7x3Bk/t5y2rVCOy409XRs5m/SXONFuLRIsCLTeyDwqYYOyhn2DRKG1
         4RwsU0csgKPHNKR3kup9wdeO09KcO9NbRALIe8180T9kkrjupvCuSDHjfFqI12ariqUA
         yooXozqsaFVBC1lLb54x43T6y1ceHIjUg8513IiOIQyRRVrGnjAPrkQ+J9+u8rVATmuK
         B+H57vHKS4R1k65I86oCptaE61H8+T4Zm1YWaThRAj3bFfVUawwRzQoO2fs95/+koRuX
         0/tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028838; x=1798633638;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ROlt/dLZTycQs6lQmnqU5s1nomkwFp6MPyNv19O2Y4k=;
        b=vZs9TpN/h+9slGXUJjmBT0Dqp2wdB6cUPnYjkU30Tk7A/KslBx/G5I1+8Ir+UjxLsr
         zB+nLnUNdBwcNq83XcONDTXauKlFVXVwe7PUNlvjlEQw8ubgIZbIE0nNNlnPMecpoANh
         NzBaLf1pqqJuMf3/mgA9OifE095ROsflTa2KtVPVzYYxWdP/M7rhmWBoVoAeCt3jWOtI
         dAA4o/ZAFqo0oz6qWGndFImOm38IQQ4Or+TXeXJ3hwRMj7TwHqyGLGLI5yu/2wvzQBIw
         tGZeTWMtmEuem9LwZdY6La2LbkZhp3d5b0WCglxHeI7COFqNsK+CAOZMntZa1dBcs4Jq
         sgug==
X-Forwarded-Encrypted: i=1; AL+hErHiB8sbhyNe6zgx6qLpIx2iTqgDeA+pDDt5cJ7DJRq/1scltstXmEEZgTGhh+9WKyM7J8q5liQ=@lists.infradead.org
X-Gm-Message-State: AB4q+uFQvAHppG/Gi51QklbKqGVEpwbQPZ/ULKNU0ePo7FBWMqcbDXOk
	dtMKILAmQP62AcbiXRHr4TmNTZZWXJkxf4UMe7mfPDlmCAxrz/wUQvTCzXCYx5PLlg==
X-Gm-Gg: AZFdTZdE1Nvxt6meA967zhnv4eP0bc06IHbgqp8l4GolP9goI+1YLIDkh98os6IhEhm
	X7/uUxFaCeuXLgqUPEXJTxIh7c9syt5Wm9o8110NJ2kD3OAnCZ/SZxZxuEFX1MXj6UXdkYzdUbV
	veXzoGm0ndtl0aOktoxzwXzX5DMEDxIwHqpKoUdT69VT8ou2uXtaf836H08txFyBXFczzbqz1FS
	STeUmxa4Zn/F03RO+IZ5bO3Y+kSiu1aefMcUCCRB6Vwm4qHZvmUSoMD6by3mrI/gSYBcLn5nlKy
	fxK5+hI/op3n3f4cUV2/h8wYIUNnvpIZytXi2RiRvTTLtwtHD4DS/CBNeI+H5ia7ejTWFDbE0Ea
	uyJIednjNDIS2wFg/aLGJ1phOU91iD5r7EIx5oVJA3jTnbK+FpdxnOS5mU4UhQu3JUNpuO1qyLZ
	DvONzSkUtnC7PFtkxU4lblDYidjen3xwUJfAr1g7yicd8m3ZSthBpCxXA0Ua80/VRkE599y4Udw
	mrDzMBBs5ICvEc4AbPGN/PF/SXnBKHyFO/SFhBaa5BWhW8krCBnCNNs4mEMJuLde1CVPToM6XZ5
	qwHAICNEAOcANXRf1pckK4lrPi1/4dUE8ddQB7Vqflx+ThIfg4a03hpi7nxwnO9KWAdOkV9Sk18
	i+EDp+pXv/ubTcXeimnKTwl36dtbpFXHCHi5/laUCuwn9FqaN2ONgaksl7n+4U5VlV9oEXFt6Zy
	lQxZVwcHeqilgd4oseR/HzZeFFPH7uTPFkg62CMVux/BVDyMMYPQE/BA1siMjmbIEqdNoGKSlD/
	Edc/VRoFPe6iIYGcZUh/OioeD5IdkCAwpfFVUsI4vVBBlTbuI1QNAO869vtAj+bzgkSv7YGCjT8
	e36eloDn17r5cWwo6LYDaKDB6PAyIWeGag==
X-Received: by 2002:a17:907:180a:b0:c59:97b3:e37 with SMTP id a640c23a62f3a-c59ea81658bmr375589566b.23.1798028838326;
        Wed, 23 Dec 2026 04:27:18 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb4bcsm325925066b.25.2026.12.23.04.27.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:27:17 -0800 (PST)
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
Subject: [PATCH ath-next RESEND 12/12] wifi: ath12k: print vdev and parameter in the right order
Date: Wed, 23 Dec 2026 13:27:02 +0100
Message-ID: <ea8002447a928bb1f7a5ab9b796b5c0497354976.1798028779.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798028779.git.julius@bairaktaris.de>
References: <cover.1798028779.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_042720_628808_DC17F8C5 
X-CRM114-Status: UNSURE (   9.03  )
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

The debug message of ath12k_set_vdev_param_to_all_vifs() prints the
parameter number as vdev and the vdev as parameter.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/mac.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 429925b6270d8..8dd4d05bb6ee8 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -12790,7 +12790,7 @@ ath12k_set_vdev_param_to_all_vifs(struct ath12k *ar, int param, u32 value)
 
 	list_for_each_entry(arvif, &ar->arvifs, list) {
 		ath12k_dbg(ar->ab, ATH12K_DBG_MAC, "setting mac vdev %d param %d value %d\n",
-			   param, arvif->vdev_id, value);
+			   arvif->vdev_id, param, value);
 
 		ret = ath12k_wmi_vdev_set_param_cmd(ar, arvif->vdev_id,
 						    param, value);
-- 
2.53.0


