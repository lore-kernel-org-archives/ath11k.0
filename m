Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5231E606A31A
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 12:45:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Zv/ntvhM;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=dSFJZTeS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XXdBcyaw3TUs79KqxjVqtJ0aJKSrtvE+9Dej4Jtllok=; b=Zv/ntvhM0YU9mZ
	zrFW1K41ZKnbNYlY1Ek14p6pNkNlx+lln3VoOAwXD4yK7+BXvawCfN83Mn5UFLW4eQsLGhj+4gTo9
	aLUtep8s6JrwbEYVxWcJfXqbTXJAut6BjvIGye9961UujX1qy35suPzAvtLeduf44eTBjoKkP03pB
	kzFIyyETW/+3/wPZaWALUrB/gIR1ALD/Fjr5xoVw02CuFFUV25Eir8VxXhDhWItFf6IuNuEwCmkNu
	Tl2tFnK+wxSvHXDwmWS5uqWrZTwtuzESRsH17FeyA2SGIvvqVw4xVcCFFhoE6y0knMefpKraLamnl
	KNRXQ/+pVCKiacbjhTYA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLin-0000000DMFs-0fhG;
	Wed, 23 Dec 2026 12:45:33 +0000
Received: from mail-ed1-x535.google.com ([2a00:1450:4864:20::535])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLik-0000000DMFQ-2bLJ
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 12:45:31 +0000
Received: by mail-ed1-x535.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso2043102a12.2
        for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 04:45:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798029929; x=1798634729; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XXdBcyaw3TUs79KqxjVqtJ0aJKSrtvE+9Dej4Jtllok=;
        b=dSFJZTeS0z2y8osnWNhrOJE1fE0pOG7dstTHpWdMGE0XqlbGos0G2OgaYGwEUg82/s
         6fKMgI7cu3oFLDoxPxKgIYdsFlUOJ3GdBAs6sqF6x305ayIQG5s+zbqE3cO31yP0tGuq
         nicfCcH80mn19KakeUWpO/r9+1ntn/npQEfnhCfbHZCvidkwNWIS3fjrDgbG8e8iKRns
         Bj3/7pX6JOpMAU6+ZgCyA1dXKDRKF1RpGa4QEo3aKTK69BaM6xPvqUPrp0C3k9vG1w8E
         A4vURpOzdZEzfEthVH5FxCAXP8wDOHce92FX4BbZyowE3Ztj3HV3ezWCYtjVt1Wivj7d
         hYcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798029929; x=1798634729;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XXdBcyaw3TUs79KqxjVqtJ0aJKSrtvE+9Dej4Jtllok=;
        b=EMoOOsv/Cc7tRgakwjS85mjqhG3f79NlyEJ2tirvhiJeqhGU7r2Loy6Yd9/uCmZm7J
         Dde4QPZylie16WKoUFaFcJzrkEX5tZqtg3HENuueCnbR4yWOoFl4jHmzt4cn6M7ZAoQl
         S+YEHgm5VuQM1FhQMs/qNUsI7VxNzqoSAXsWN2LXPToEjneKwpcvzaUyM8WNZQQ8Qcjl
         o76BlnNELuci5IYkGQwUMQC+c1OK437qWdZcvhbW/EgrUQOqQSmM8cjs3wYJlsQ3c7LN
         M3xc9SJ0LBD/rwmou4pxlI6qGHx0HJUtEOmYcaQ2+NI90Fr9nqSkJ/xWDhygZJmi2Kva
         XmOQ==
X-Forwarded-Encrypted: i=1; AL+hErEQhA5qjdy9WccSkI9Q7v9MFJL1dUlpMlo3aPa0dXb2UBcKVG/cvZhsoSaowhomD8mAPATTPXQ=@lists.infradead.org
X-Gm-Message-State: AB4q+uEAtitRmSBr6GE5uXzQwAEaHuD6WnVgn/+fWAyx4EZGdkrjyrO5
	pVlXHOjzUJDLBO1sckbWhV6voe+taOg4RtQs3fgYYAW3JHhJEg3/zivLQZglwiXat7Qd2ED3p7B
	2f8Ov9yjb
X-Gm-Gg: AZFdTZcDr+xoWzBmnuT4iLe2DrGICd5SrEHAfRSIFlGIDnr+uXHq6NYD4lolqGjG021
	9cJYyVkHPpyZ9jVBN1tUozGAyy5EJBNt9+9yRI4wPvd+tvl0LfNXDaB2d8vPqnL8+HznGRtrdUR
	wkJhSj4vyeE6dtUzzhHE9jZxIY2AkVpUnVP/MsmdhHbT5TjB6nRtv5AbpPUTN51UPKs0FJCKiaR
	OBvjD7jNXJ3aQ12upsYjr8vbMYwNqU672EYIXhW0CND5veGeY80mRvOT0pAaqvgi0MKKa4k/3Kv
	LAu5xfBrsAdLkoj5U8w4a8YdpoPMQeTyN6gMrhuhxUQ2YLyisINy9eabpuNrz2Igz3Tij9EcXwo
	AOOsl29GzQi79hfiTfwk7iVO03S7f+kFrglqNnKrjh+Yq9B4UDtDvM0CbTxdRdPfrHdnGhPLH1Z
	ua6ke4+7TP3dXS6vA9cm0/aGPBC+v/Rd6V4bsUXu2UVqsyyrjgVjAJTUTsDGHrOhzwV8fua1af3
	8XLJkaqkB1ar4GxISCnwsPLdmrVQVVHDFl/6oGrcjO6fLVcyw8y5FTkVICyXXZEoyzVsDqD4Vzr
	srFW/m4DKn2i30AYyDgCCuaZ0fc0vt1IRoYb9uausRCyq2evBtw2Q1AziI/JDPaI7O1o7hSC4iS
	ffeXQ8bjElCKqWDic/py+NDM8siJljJtVOoLm5/+Jxk64wuBkGTYi8msMDe0hAnuFfC4y8DhYpL
	F52DFLObJxCGnYro9EyWQY1vlo7WQ88rjvtVwlJ7uCGMf4bfwAvLGzIwzkFLsJK9Uv0lZ5NywkW
	8FfVB541Lxm6Way49qzEWEo8mMIuv/YWUNBYkCWwCEsqf2R+i81EbdX9B2u2qg0Yb0MJtngGx+u
	AH+WxW2CMwhPP5ptzgKj37gPSW9ujvtc1AKeKqKKY99DUpHGlQDHW3c=
X-Received: by 2002:a17:907:9624:b0:c55:731f:c5ff with SMTP id a640c23a62f3a-c59ea5ff396mr371278666b.1.1798028518055;
        Wed, 23 Dec 2026 04:21:58 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de1bsm323884666b.81.2026.12.23.04.21.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:57 -0800 (PST)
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
Subject: [PATCH ath-next 02/12] wifi: ath12k: count the header in the length check of the HTT stats
Date: Wed, 23 Dec 2026 13:21:42 +0100
Message-ID: <7facf4843871bc3e66a658f98b8ded8887ab55d6.1798009677.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798009677.git.julius@bairaktaris.de>
References: <cover.1798009677.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_044530_666843_92D0598A 
X-CRM114-Status: GOOD (  11.46  )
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


