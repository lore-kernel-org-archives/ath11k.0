Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8E1E60A5BEB
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 12:21:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CTwPl6xA;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Z1JVjPEi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yQSfGjW9sqCA8Sg7s7ybQJqE6VMRMac/PAe0YHWi2rI=; b=CTwPl6xAwSz+hK
	BwVT3E3ARSJdHafRIK38bLouAEBuD76w8ziLLInPX4K0YeB/alXsKege4zAbHvTo0+4PAVG7bxcL1
	e2VcaQpXVCidbgS3p4oiXwWhcb6baXhoql1I/L30X9K9DWsKKdeUk8JA3pcLjudX5//d6rIBsv816
	JhANSNxGYaHYuKloIIRBjitvbyOL6DIFKrdce1XacMv8bw/CHcPbjCO1/QLI9aXUaXUl6eiJ/K9sE
	OgjhvL0qPUl05uHzXjDa40YmKIpr22cmqANE1cYdM9YP8MrBIxLJfFceDfhebW1juSOReDolCgDLh
	Ecgl3Ez1q5mWlQYTiMOA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLLf-0000000D96T-48sl;
	Wed, 23 Dec 2026 12:21:40 +0000
Received: from mail-ed1-x536.google.com ([2a00:1450:4864:20::536])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLLW-0000000D8hr-34SW
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 12:21:32 +0000
Received: by mail-ed1-x536.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso3445955a12.1
        for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 04:21:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028489; x=1798633289; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yQSfGjW9sqCA8Sg7s7ybQJqE6VMRMac/PAe0YHWi2rI=;
        b=Z1JVjPEiuRLkhsevvHTFHpUhRd0KDYhwfiNeW3xvQKLryjO4k+Lm8B7JOGNj1V22xX
         +a35r4yjH39X570SGSxYDd0h3ephkACSHlLFU4ojpBvppIyqxqkG41yN0/0/QjEO4Iei
         ICzFU/MNUfrNfGUdYDWeFanHGERH5amUw1l/l51ET18FW9lXVfB3ilxe+FJEMsQrUc+N
         HrTiDJQDCnxx+u7zTBA69fNE7Fq/EQcRvlQpfefE8rOESLT+VolNin7kQveZvptXallb
         XvGo+E2ob0NGqHcq3c3xUe4EfAM7U6J9l+yqe7z9UpNDZGOXLsKcKamPT/VyeXcc5wWU
         8NcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028489; x=1798633289;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yQSfGjW9sqCA8Sg7s7ybQJqE6VMRMac/PAe0YHWi2rI=;
        b=myiHLj4P3/aLF3CRzECq084TsMxsz5ZkYxVA9aqifNNqEg6o2uaCjaa/zs8M4aO+XF
         ZjJHerBfDyIxHYBQdbBM5JG26qhe8Y9wxUAIrYBj3jgESIImICDN8/URo4fdBOfbowDT
         yGPRXOrDYWO1YDP4DAfloJK4rp2y1Jj2AKHrocDPykRGDJJx1irBYbASAhAg37vNzmLX
         x8tdIKi0aF9peioHobmgAsueVYsFtQ2R8+Ze7UbTEQf/Wk/Dk5UcFGjiZ8xzlIBy3dzk
         AKOEqKOpmDEviqp1Fq67Dr789nAX27qTdAN3GE5kcIArKwAyh4Hf16BdzQah6z6ZpM5g
         QyzA==
X-Forwarded-Encrypted: i=1; AL+hErHbKTzY6PnwDGmRs6y8VljDUntZNDsfLoxuI5P5WjxFJ5Czaclqw9z5F8t60halk0haj1srVB4=@lists.infradead.org
X-Gm-Message-State: AB4q+uFv/iNOr6Z9eGZyOdzhZJq/hdaOZm1tZthz87mDBknWOtYesrlV
	0FYT9cLXRZ9ZgB5Fj9EsMrqHNu9sbL9/vqPJWna3HHbWrCHtVy8iv7izdyTv+Pixdg==
X-Gm-Gg: AZFdTZfjLl6cu0WL9LT15KaCHnX3i5cuUfviWB9TEPdkNK4E6yPqw8VMoMjigxBtylb
	U2LHHk+PEjYRjJwtxFtTJgUZ9Pi9dpRK6tkAtdfPg6koF0moHCk9pq59s/LzFk6tuEp3BV7a7Yq
	7C80JT/aSVnLuOeqWCpD9KPcw3+zGBCMificKbUP3ATcFvipBPSzCDUBEZOm3ribzpTDoS31hky
	PrVj0NAND11zoLMWxf1CgMt8IKkm2fusJVZDs3pmEhTkpjPE5/kJI3cCqBc1/kb4SvRhk4+UK1K
	w4NTud13kMZpsVz5AVOhr6+KTTO76gNDSI8MYJPtScPZ7M5NaRUcj4wlGQbhwJxHXTnYT6vs0Ih
	hk81B129fiK4Pdb/yCmh9ogfV2olJuFQP7ppZw9CXY8xt+0czmZBxIYzCU+04wVwZWl7I25Qz5m
	C/bxwS8bgRKsMRr370y9g/sh5/d3+sBpTRp0yBHznlqGtMovo7Bh/kX/qHDPX1jDJPBvTKMde9J
	NokqC9O1b7afTM3Xo/DRcUA97VaOljte3p0TJapjr8TjUjkD+61RflGp0Ym+D+qlwojNRoW8yuC
	c90XOIUKyKqcUWGPFZSohvCdIWjQsaRCbzv2Zd6CEgVhpWoKkkMDCODs3F6NM+ebuYUWYsRflxY
	ZCfRS/viiolBo4h+ZiyFk5a5JeFBGf2KIkQft1kD6z6mqtk68VNpLKLN0tu8QTDEfgZBp59tqw2
	Qxf+mV+eL16yWBEHqMX9CA/OxkpkYBUTwJgb9Yc+/yMB49lYbbtmus8CmPiSHlJcU4Ol7krYODq
	r5DCsGzKv25WfZIJ92FTCszSArXbxaIVU/cwJIw8IC1ZYxXdxTvw8Mh/yDyi4PbFwLFhTIEzL6C
	vUYAQAW86UzKJO568wjjhmwVM/ka2NB3/Q==
X-Received: by 2002:a17:907:9d11:b0:c59:ec12:fd8f with SMTP id a640c23a62f3a-c59ec12fef0mr356794166b.26.1798028488644;
        Wed, 23 Dec 2026 04:21:28 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5999fa7f9esm318152866b.0.2026.12.23.04.21.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:28 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Kalle Valo <kvalo@kernel.org>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Kang Yang <kang.yang@oss.qualcomm.com>,
	Aloka Dixit <quic_alokad@quicinc.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	John Crispin <john@phrozen.org>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>
Subject: [PATCH ath-next 01/11] wifi: ath11k: do not warn about a vdev without an interface
Date: Wed, 23 Dec 2026 13:21:16 +0100
Message-ID: <fa8d4db633df2f5d36c528423cda21f6a9472be5.1798009677.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798009677.git.julius@bairaktaris.de>
References: <cover.1798009677.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_042130_794192_49C11F39 
X-CRM114-Status: UNSURE (   9.17  )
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

ath11k_wmi_vdev_up() looks up the interface of the vdev, to find a station
that uses a non-transmitted BSSID. The monitor vdev that the driver starts
next to other interfaces has none, and every start of it logs

  No VIF found for vdev 3

The lookups for the vdev statistics allow for this as well, and all other
callers of ath11k_mac_get_arvif() print a warning of their own. Drop the
one inside.

Fixes: 7d992bd4615c ("wifi: ath11k: Add support to connect to non-transmit MBSSID profiles")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/mac.c | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 74e552149bcdb..7ce85b0198824 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -583,10 +583,6 @@ struct ath11k_vif *ath11k_mac_get_arvif(struct ath11k *ar, u32 vdev_id)
 						   flags,
 						   ath11k_get_arvif_iter,
 						   &arvif_iter);
-	if (!arvif_iter.arvif) {
-		ath11k_warn(ar->ab, "No VIF found for vdev %d\n", vdev_id);
-		return NULL;
-	}
 
 	return arvif_iter.arvif;
 }
-- 
2.53.0


