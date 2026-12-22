Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBC76606A68F
	for <ath11k@archiver.kernel.org>; Tue, 22 Dec 2026 21:30:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZGfmbBMT;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=vKGVfPzM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=tC0/YuaOVJQERYM5O5kgxt815SJeRV9gd2haa+gFxPM=; b=ZGfmbBMTWUZOO3ad4/kQaoeSdW
	SJSti8qTSYi0iZXmevsFuxHygIPpVN+4NvoxOZCLD9257ItkJXysMeky2SY1kCNC5BqlJhSfIVqEt
	wJ0imR5ev86zoYIeX7r5opOwOX0Tt5QbKcBprVVxxoOFIy2ow0/h6X2CKHMELevOEqBU56qkgp6pd
	Fayabqf5McMDC3+cc3CHF01FPWPCvimFqapxaW/6BhAtVKLki7Jn+q+Bz/HNOxTKF7PMvTsfPLI69
	E1abPd5Tzr8NzJ38fUaSP004VuvcVuRsmtSUs+zZqAvrhFwcpD7LepmRZ/EcJKg1OTharQlh2TNHH
	o0gM6mtw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg7Qn-0000000Bc1q-2BWk;
	Tue, 22 Dec 2026 21:30:01 +0000
Received: from mail-ej1-x62f.google.com ([2a00:1450:4864:20::62f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg7Ql-0000000Bc0r-2tx8
	for ath11k@lists.infradead.org;
	Tue, 22 Dec 2026 21:30:00 +0000
Received: by mail-ej1-x62f.google.com with SMTP id a640c23a62f3a-c599d98db65so167708266b.1
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 13:29:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797974998; x=1798579798; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tC0/YuaOVJQERYM5O5kgxt815SJeRV9gd2haa+gFxPM=;
        b=vKGVfPzMjq8oDtYUoOx9Avx3XwaUpc5sKeFcu5YXQrEVlm7j99om2yr06EJCMbzdnR
         y3I5/Vc6qyFoEZzZnCAZ1ouZ70WBEQM72fa3d6Sd7oqdkeSxj79r6uvkbNnF7W2L+Cqc
         u05FiRKSSMF+vACbDz6EhhwHNG7zmkIZFVKGHJHA2hqiTfpYOdlav6gSBVZEU1Lf2HAS
         gVXjbpU8z3t9IBj2z5t/fWSCD0Xl99OejPBhGXMBX3YnWTkDLw7r2c8PbO9+nK6t9WTL
         Fq091JV2207mn1z2jSDYWd/mfvDanJptF36GKlD78agAHscta00OaJqlr1rc6RMcw7eC
         xLHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797974998; x=1798579798;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tC0/YuaOVJQERYM5O5kgxt815SJeRV9gd2haa+gFxPM=;
        b=VZGBJ6o3bdjKk8qWF+384kAP8torwOU47dIw782uYJ/8zsf40F5E7xwBQi/e4ENQdb
         NwylJMvFhKX4Eq+MAaERp8UJSEDedRPuGPiwtfY/i4b1VN3gDEPFM0IUZIYsaeLfLS7g
         DZB4J5Y8zmiCqGbqpMwCzd8OwWYCC5HeFdVBPoQ9gla5lpgTwuPY1M0az7k7fVy727kn
         p0uog+3JY7EyKNvfYkBhSPbVOC7TqnUCaZAkuQf++5T+vfISm6PVTRb3EsueClzD7EAg
         CdLA8OfJIoZQ0sx3o5WR9rlBKuPOQ3isP/eO0LKsJtDDfa9L72ya3KLDEzcdalEUdg/4
         QjzQ==
X-Forwarded-Encrypted: i=1; AL+hErGbQ0ohJOTspN9QqLMBIxGiiILgfrUcyKVCFrEznG9mg2T3Stix5hU6Wxgqxbs0bCeXnFQ61YI=@lists.infradead.org
X-Gm-Message-State: AB4q+uEE3eAy0bJr9pzwSRuY7AuSDHopDBqBe2yB7tWjg/VMxytdebLN
	BICbtZroK+KoRmU3oY/bvKb3idrxbnhBYSHoLyOaSVTMzwPNCravGJ1n+QgHf5IONQonqo3q2BM
	ek28AzBwH
X-Gm-Gg: AZFdTZd6kQbuJ480nVLvLEIDrNkp/n/KNv0o+e2FDpXc44aXhnSLsrzTuNVUd/tLvam
	RLn00M9jG6zOG0jGzwa5S3NFPP0VDtHowbM3G7PqRU0GSlSYz6oNBL4EvdEQlXZo827rjzsa4Kj
	SkZT3djd0FsBVPj3+sWGiNzTNFdvkOzMg5Dc61rXKauFFcXjtK3xPYiPoVjH5Oz+N8QcCCE/cKx
	wYiwEYdh4kxAhzmvuCvEVKG8OAjSW2IlQEcvsOiKgtvuhhFeopg0AA2XyvIfU3x0AJoslR7BV8L
	9XxI4Wj+yk7X/FO5hldD5jQM9nEToAymVojd0asEE9wNy6jhfn6rKHbI4sOGzNz1hd/hlVhftdh
	Tq1yaWuq2sn2lvdqGQITC0P7xInMeRXaLBcjTx+kEfNlZ5H6NpJCox94mDpsjblddLpAXf5IHx9
	Em0VODYz5XSomuRasnFO4WKFIJXEpl1RtsHUJMpzVQG3BhnCnrPnr08ubOd5kb1BSegGykhwjXj
	Fw5SPb7PesSbGBWteSUk8+zm5/kPL34i+ofuyWr+O/I2KVbVtHljRLsdmmfID/Rpa0ygxAcp3j/
	4DpRTSoZBSc9C+i9Fc6oWBLpSIOjy5iWTSIzMVAJgXn+wXO7HPn8CFjSexijIgnfKzKvhh6NJl2
	q6mPIVnal0+BhbxtLczurPv9CmrS1HDWeSLOk+dLmgn2/f46PrtFCbLLamB4iZ0XgGav1d97Sz6
	plk+G86w5iOPN+fvO4vUVTmaoLQoC6i5ekpxJGhV2Bw1eLmxsfFpoXe/TgJ2x563I/KOBMBoBaW
	5XGL9Nr1mS1R+3qDjtQq4WjHBK1Cgmt7CCXwiMp3kGdT72QG5e43MTnthDrYpTaNYOfPMh2IHJN
	City/KsfdL7CuuQvWllUfoUogUklwso=
X-Received: by 2002:a17:907:3e0b:b0:c59:8939:43e4 with SMTP id a640c23a62f3a-c59ea811697mr229449466b.19.1797974997350;
        Tue, 22 Dec 2026 13:29:57 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d3f3ae0924sm388995a12.8.2026.12.22.13.29.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:29:56 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: Johannes Berg <johannes@sipsolutions.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Robert Marko <robimarko@gmail.com>,
	linux-wireless@vger.kernel.org,
	devicetree@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH ath-next 0/2] wifi: ath11k: read the calibration data from NVMEM
Date: Tue, 22 Dec 2026 22:29:52 +0100
Message-ID: <20261222212954.1594349-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_132959_754157_D8759851 
X-CRM114-Status: UNSURE (   8.26  )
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Many boards keep the calibration data of their radios in a flash
partition. ath11k reads it only from a firmware file, so userspace has to
copy it there before the driver probes. ath10k already reads the same data
from a "calibration" nvmem cell. Do the same in ath11k.

1/2 describes the cell and the "mac-address" cell that ath11k already
reads.

Robert Marko wrote 2/2 for OpenWrt and agreed to this posting. I changed it
to release the cell after each read, because a firmware restart reads it
again.

Tested on a Xiaomi AX3600 with kernel 7.3.10 and no calibration file in
the firmware directory: both radios come up, and they do so again after
each of three simulated firmware crashes.

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (1):
  dt-bindings: net: wireless: ath11k: describe the nvmem cells

Robert Marko (1):
  wifi: ath11k: support calibration data from NVMEM

 .../bindings/net/wireless/qcom,ath11k.yaml    | 14 ++++++
 drivers/net/wireless/ath/ath11k/qmi.c         | 48 +++++++++++++++++--
 2 files changed, 59 insertions(+), 3 deletions(-)


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.53.0


