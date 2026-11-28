Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AD1660A262A
	for <ath11k@archiver.kernel.org>; Sat, 28 Nov 2026 23:40:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1sZEookD;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=X4ecPpKu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wWWQrrNuqIrmabbLqYTGtf+Qdwk9IM5mg4rRAxVYbMA=; b=1sZEookDqQtcvz
	bLxSzdbEk6/+If+r9fv9nwdCLsKzpb7tEfUqHdng/iIW6fgZS57Og8uK2MAU854vcu4QkbaaJVFlg
	0vcB7iTvvWFIDaFXic8+blPJ8KsPL7Q1eAeqMNKY1lF6AFc+Q972X8expQg4Lpm3GKCcatL8qCDFG
	/b22DGdbViZM0Lr4OBK+4tMRiaeEI1pqviipEcg10CzHwk0cW2/hyrTlWuUptDvwhi8fL+0OFIM+7
	lUiosKoimEitltaWiPCy/WmWjnHgjmqiiRB2mdOcHo5Q3tGyquHA9DeDUvM1ou0bG3dyWxRqaHaWk
	LGQBglvBlFkVvPE4/jCA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXS2C-00000001KBs-0hLE;
	Sat, 28 Nov 2026 23:40:48 +0000
Received: from mail-ed1-x52e.google.com ([2a00:1450:4864:20::52e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXS29-00000001K99-1HlV
	for ath11k@lists.infradead.org;
	Sat, 28 Nov 2026 23:40:46 +0000
Received: by mail-ed1-x52e.google.com with SMTP id 4fb4d7f45d1cf-6b167ffd132so14459496a12.1
        for <ath11k@lists.infradead.org>; Sat, 28 Nov 2026 15:40:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795909243; x=1796514043; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wWWQrrNuqIrmabbLqYTGtf+Qdwk9IM5mg4rRAxVYbMA=;
        b=X4ecPpKuxf5rqs82iuF6sH8699tKSzHx30FFwXTDfNNzala0uKCi8dWTw++0W71amw
         ky+zbALLI+FIbwK3EtGdKFPiaPwSE29mxW6vbfGVlCG8HIX/9XYNDo1zAl1tOkBZVBdg
         BaZkLKqAWRysbmDK1fwUhW2ECNGRKCL30U8fCX8yfZ+fGhIssNJV262uTeTCHaGXJVxA
         W7CLnsoRrqCiZSFbtiJQoxxi7fSHvNUkxtZJOK0x+wXI1zsbU2zJAm29SC/CuimK6/t2
         031li9Eg0ZSSh6omU0Zz3Au8DWnnNgedPzP1+OLREIhpJsOc7rlJ3awpXRcc6RzY9qa7
         XB6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795909243; x=1796514043;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wWWQrrNuqIrmabbLqYTGtf+Qdwk9IM5mg4rRAxVYbMA=;
        b=hZJpZP8c1+ayJ/APNj6gqhIFKIdPzR9rsGrkH6pklRNJCLxQAHTbD2l6lezwugsJV+
         1lzijSF15/uHEYG+Jlo+uv9xm9yYlfpXBHX78PAfQY6Ep0mFlbI9tW4vdKYVcbnN+yrN
         AcZ+g7DGXwrbX1bv4fsAu/Yh87p0I/xmxJabISd933hsJ2F7OonewgqPBv8d/7nYo3cY
         jpl5erNxFv8PmM8qHyMhfjQKJ2y/1FK/5nVd005GWSQPgM6zWpzePFz4gfNap3z7AjHl
         4lHJK5pLnu73H5pOzUPoa0zi7w1EbYY8rXo686UeDEeh85HTRlwAcjFzHWXuWTEitWOO
         PYCg==
X-Forwarded-Encrypted: i=1; AL+hErHcWQc6KnADD0LBQYX0v9GkmDoC0zjk/KcEcX7in5+V+L8dnNYFnQSQy5CzmJ9CaubJbXIx5dM=@lists.infradead.org
X-Gm-Message-State: APuU4Z8UnK9NQ/PDb4kx2f64qYxPMCF5c8J4xY2n+blCSFJ56WVg39mg
	DNZVzpkgL2YE7S5u1Vf9eOGmLsBd0OfMffYffXVoU+PhrezXfc7gApauyeScSxXxsw==
X-Gm-Gg: AZFdTZfVbYJwQ8mh+VT95jW+t22sxOeSd5VoVwec0K9Hm2m98FnCbBUZutFuUlggphp
	lHMbVwe7kCjL4L496Vcjnn+8/EFqOiLLPnCXbX/0NqRvz+s2oGbS60I11GcSuRyoiOyT+GvPqEr
	X+xoVhYZbc1caVy97Cv7OdC9Mp6xF/N52K0YSByKLYNJQfzIK9GBaPYEUw+dko2oXwakg2Uw7Sn
	60+gZJ8K9onpul+A54gG2fv3HQsYC+IkGQKFvd/Q5mL4z5dubva8r4uEhAEgc2oUhOAxlJN3uxk
	awiHdUgrwJdU3ZBRsuD7GY34sHb8nWIHjvxy5QGhK7r6cxoO6pMAqvy28l9aD0K4iezKVDG+xtc
	2E3QFPWIpAIcA5NwfMfaeP6O2OyPlloHFqoktUsPCwjeOBWKq+0ocQMCazs0KNhQ0H9t5T77u4K
	0IJ0KYNTC2946EZkFjVlrJJp+3/bSCqrMi/OPUrVPaVb5l398g7M78rXJ6K8kAvNgHURN3B9tX6
	T7YGIOIPLIImxEiYZagSHZ7OTB+yqBoqZN5z13HDF+5yDUcrh5I5IbIZcooDd+qTzT/uWCnv0MI
	4qc9Ldy02TWCMLCmjlbd27CLxhtocBqJClJINmfhBOakXXRGCm5yNVHpbJt8Zfc1ySkif52G3Xb
	o3f+kKuhQr905HgJWmLHdIIeZt8KqlSfJbWGIruKdahKzAcNZCCpBYMAsWGSFtlp4fLEXEgbezi
	ZRfHbD7Z3zFwmQq/x75N5YTf8RIJmbY4IrpFi1IfGCShyAx6ToXJDPvZoV4fmg7bK3VRdiat0Db
	hDBRyQPohsdsygF5npFINOPYaYKz7B/EIDuBLBaJiRcC/bHjTKz7wNuooM8m8GvynStPw48jn+q
	6V05l2WtwDBf3Q==
X-Received: by 2002:a17:906:8316:b0:c40:b59:f with SMTP id a640c23a62f3a-c513ab2c7admr1751338866b.47.1795909243405;
        Sat, 28 Nov 2026 15:40:43 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.145.248])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afec08asm1011946966b.73.2026.11.28.15.40.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 15:40:43 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Felix Fietkau <nbd@nbd.name>,
	tamizh.raja@oss.qualcomm.com,
	jtornosm@redhat.com,
	baochen.qiang@oss.qualcomm.com,
	rameshkumar.sundaram@oss.qualcomm.com,
	vasanthakumar.thiagarajan@oss.qualcomm.com,
	sriram.ramachandran@oss.qualcomm.com,
	yaojiale02@163.com,
	quic_pradeepc@quicinc.com,
	quic_msinada@quicinc.com,
	quic_vnaralas@quicinc.com,
	slakkavalli@datto.com,
	kvalo@kernel.org,
	sven@narfation.org,
	john@phrozen.org,
	toke@toke.dk,
	Christopher Griffin <christophergriffin05@gmail.com>
Subject: [PATCH ath-next v7 04/10] wifi: ath11k: report the pending tx MSDU count in soc_dp_stats
Date: Sun, 29 Nov 2026 00:40:33 +0100
Message-ID: <20261128234039.2255455-5-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261128234039.2255455-1-julius@bairaktaris.de>
References: <20261128234039.2255455-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_154045_364549_2CEFC660 
X-CRM114-Status: GOOD (  10.37  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Nothing shows ar->dp.num_tx_pending, the MSDUs the hardware has not
completed. Print it per radio in soc_dp_stats. Divided into the pending
airtime in a station's aql file, it gives the airtime AQL charges per
MSDU.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v7: no change

 drivers/net/wireless/ath/ath11k/debugfs.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/debugfs.c b/drivers/net/wireless/ath/ath11k/debugfs.c
index 70922612d3fb9..ffe1f466aefb6 100644
--- a/drivers/net/wireless/ath/ath11k/debugfs.c
+++ b/drivers/net/wireless/ath/ath11k/debugfs.c
@@ -714,6 +714,16 @@ static ssize_t ath11k_debugfs_dump_soc_dp_stats(struct file *file,
 			 "\nMisc Transmit Failures: %d\n",
 			 atomic_read(&soc_stats->tx_err.misc_fail));
 
+	/* Descriptors the hardware has not completed. */
+	len += scnprintf(buf + len, size - len, "\nPending Tx MSDUs:\n");
+	for (i = 0; i < ab->num_radios; i++) {
+		struct ath11k *ar = ab->pdevs[i].ar;
+
+		if (ar)
+			len += scnprintf(buf + len, size - len, "radio%d: %d\n",
+					 i, atomic_read(&ar->dp.num_tx_pending));
+	}
+
 	len += ath11k_debugfs_dump_soc_ring_bp_stats(ab, buf + len, size - len);
 
 	if (len > size)
-- 
2.53.0


