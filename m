Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D01B660A260D
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 12:21:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2NP8IgLr;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=OIhMQ3Ip
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=w4zJAKRBydDEX5KVGg2BT59TeRWZc/kNZOWCxbfce7I=; b=2NP8IgLr0KgzUZ
	EX+MmT5b23omxG0VVw3hOtiTgGbDG434K7bNgfFr7W/OOKBQAtVR9q5NLg9p453mLitFD/7vzFizU
	bFrcw57AzDDY1EdOrXAdstW+tbupziOWACn7o0gA5B5c4k3KIPBqlbfLqlrh5gtkGgk6In2HTmPB/
	8eB/EzXxRzuSBMZLtpLSibKVXWp4KGTZwkHsqLKb/TaKrb/wUFCu1mBwgs36zUoRjp3YA1oXUB1qx
	I6IaUKM0ib9uZ/pl3ldnlO0e8sNgR/gqo6mpjMnLa5q6F2/f+4OshBgV7XXqc/GpwNCXZ1zPYQKdT
	5+mUo+ER2pXn++XQttYg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLLT-0000000D8fc-1AYO;
	Wed, 23 Dec 2026 12:21:27 +0000
Received: from mail-ej1-x633.google.com ([2a00:1450:4864:20::633])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLLO-0000000D8YW-2mXn
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 12:21:24 +0000
Received: by mail-ej1-x633.google.com with SMTP id a640c23a62f3a-c59f8a10782so130625866b.2
        for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 04:21:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028481; x=1798633281; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w4zJAKRBydDEX5KVGg2BT59TeRWZc/kNZOWCxbfce7I=;
        b=OIhMQ3IpNvrsOkG4MTB8XNMuTVydf9njLqqSdJsglnEm22Vsn49C/tvNEGhLMXpp+3
         BVjrrNE4qCS6WYwUomZM1CDOlmBPV/J2qakMFHE1atgGnMPqpzxJB4orZjHzkuB+lvtX
         qBQ/gjgNJmyYqzPZ2YpDxWBMLBZ7XPyngVwIC40x9Hr5YMcpscBGLTgMI/LOYGbs+6mV
         jTnUj/wOzv1DKtmXQB2V4DUZ1tfLoW8F1joAczYFYBufeDKc7Sw+LOx6t/6qYLmIL9ME
         z3BFZj4H3H/S1JzV/XmMvxkjaNvfa6tx3SiRU+5Mllbgzd9VTl/ADKsGElptaWKTN3qN
         Ij8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028481; x=1798633281;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w4zJAKRBydDEX5KVGg2BT59TeRWZc/kNZOWCxbfce7I=;
        b=SC3uLA8/gPeet/t+bPYlP7Qon56FfcZeGgVlNcWSWPI1RfXzczSEdCqOOiIRIK9mTl
         iSLW8FK3X9NehDbpW+bhZvCaQKrm7/tB3Cp/NiMVNf1OK54pdhiqEDG3OB1BUFH10rbO
         9gJKbkVdm1rGgznSAs5NDZMQw/oBBH5T9GUwBm08EWYnCrjeWaRNoFmmv0pHdblxXhPq
         +8PoSQcprzsF+GdopU128lv7gAXnL/EowzvdScnzFL+uHTCiu2b02S0sdLRejwB5UjPR
         xDjRAyZy0BPr7YeIx593QxpSupIzS+/8CGNC09PTD4zLeI+C7tLrYDacGfUB45C8Jaiq
         ICvA==
X-Forwarded-Encrypted: i=1; AL+hErGy5aBFggGliDXqItBNUQIXpwA/HM4bjwM4pS6XZzBGJelBvGzl4wk4bk102ADD5hg+xUVNS8k=@lists.infradead.org
X-Gm-Message-State: AB4q+uHH8eib9M4Z3l5Z3/dxxQ4wbUEqzG6RwPQYTSCu/tvZDudmmnh1
	DEUGy2FpxUvTlzvbkSw/Gemcdh2rAaBlG3qFuuqNlQYeYhMO8nGQspD9SrIYiOndFA==
X-Gm-Gg: AZFdTZdFGZNcwuKUYoZcAxZ7ZR/YsTfql2JsxdMVrWz95u6G4giRVDUDacseSdacXO5
	NpIQ1EcnyYEFzX2tJeeSFWLLesWPmC9D9o92Xabevn7ArvJ24FdKpELVVoHG6wrCe2J3pNdglrt
	Ek0quRk8954UAORjRrMtwiBUkLGiqlyINN7eSQNkSLqTm7wX3aXgyEqx1d66lw3p5/Y8Ht55c1E
	FHTA/skeKB6hmPFxqZmjh3J+N9hIQ5wyy2magqqFto5NwcLmy97Xo8RNs2KV4VihWKdxjhRr6FR
	69MPZ1umnXXwItI8qQtmSn1T+u4xaBgnY1NzMhN1Dwgoj9tQbim3cZDEsuZFp33h83PC5LCiHWU
	NEI9xOZxxKv32UKBEfYxKvrPmRqjSxY1Qg+/3bHCUitqI178okFDeqg7t8+KoJM+48uyASVMxzA
	0wlSBxqUoZG9sPCIRBQvtjU/+BI6paqXjpoEO0tbpuXsAUllqVPv3/DVqqihUt8K6fDtPDOAO23
	9wZwl8aOfvhXGMvdVq16zhDsTWyETsMEicUl6G+ieGoMDnH+Qx9juW6XCbxdm0C4n7gLpUe9X9Q
	mJH3AtUDgqWDUIqL2E81R9IYMjebJ4002zTC64J6TVIvqZStzt2V4wALsRREPXz57nsMvo8mNgY
	Peuk8JVYsWpu2oy4kz99/guvEBc30sa7JJo5DXa/EDBWp7534pCz35m/yVAcVBdjkEz3MaTVbDY
	iADnIMC2x24rN2ooI/nRDBDNZDy3S49moJKPJPYGd5SWiPPHNQT+zTKWChtp+HLFgz6h/cKDFz5
	LlC0sKALDdCSIV8biqgA/PHw2Utw93S3GEkuOgAS8hRa6+HCml3HpV7Xn1nIwmsEhjIzmV7adVf
	5f3HKsZqHPMX1DTa/U6xAdRAomuAdCUYxw==
X-Received: by 2002:a17:907:a287:b0:c55:410f:73a1 with SMTP id a640c23a62f3a-c59ea7bfd12mr369532966b.14.1798028480894;
        Wed, 23 Dec 2026 04:21:20 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm330889566b.24.2026.12.23.04.21.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:20 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Kalle Valo <kvalo@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Maharaja Kennadyrajan <maharaja.kennadyrajan@oss.qualcomm.com>,
	Aditya Kumar Singh <aditya.kumar.singh@oss.qualcomm.com>,
	Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>,
	Christopher Griffin <christophergriffin05@gmail.com>,
	John Crispin <john@phrozen.org>
Subject: [PATCH ath-next 3/7] wifi: ath11k: register the cooling device of every radio without hwmon
Date: Wed, 23 Dec 2026 13:21:11 +0100
Message-ID: <b788164bc31585c072b66ceb17205a37a09c856e.1798010044.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798010044.git.julius@bairaktaris.de>
References: <cover.1798010044.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_042122_747735_1ABCFA63 
X-CRM114-Status: GOOD (  10.21  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath11k_thermal_register() returns from the loop over the radios when the
hwmon core is not reachable, for example with a built-in ath11k and hwmon
as a module. Only the first radio then gets its cooling device. The others
cannot be throttled by the thermal framework.

Skip only the hwmon sensor of the radio and go on with the next one.

Fixes: a41d10348b01 ("ath11k: add thermal sensor device support")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/thermal.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/thermal.c b/drivers/net/wireless/ath/ath11k/thermal.c
index 67246b5ca5bf1..ad3b53d992eaf 100644
--- a/drivers/net/wireless/ath/ath11k/thermal.c
+++ b/drivers/net/wireless/ath/ath11k/thermal.c
@@ -192,7 +192,7 @@ int ath11k_thermal_register(struct ath11k_base *ab)
 		}
 
 		if (!IS_REACHABLE(CONFIG_HWMON))
-			return 0;
+			continue;
 
 		hwmon_dev = devm_hwmon_device_register_with_groups(&ar->hw->wiphy->dev,
 								   "ath11k_hwmon", ar,
-- 
2.53.0


