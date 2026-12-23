Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 658DF60A2639
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 12:21:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4InPX46m;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=I6/tSUJR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MNWWWwy4sl9EHYsC+W/kJ9B1HFX+IP0mmJ8TTaXmPbM=; b=4InPX46mTQn5kr
	WFlK5xl4ojQnvvJq7Fna8+CuwXHZ5RA6mUfe+0bMqdssMXq5j7nI6TDV6lMPkv/kZ98s85V30nJBZ
	jC29OCANUgIQHGDNtK60DzYa2FQQf7tiaaY9jRTLtplroDgP5HZhxLlkEHohbCzRkVjKn8YiQCdyv
	jaNg/14/TH03t/KXuzLexoLys5l7oVCeEdZq/q5xKu2LSsRu+oib43zcZZzKIiBmD3LhxXJu4mtdv
	NuADQoRbyEla4PXKqfSS6Y5FyPFTThO3nd3SJd83a5Q78gC6ZPRDPlzPlfcOIgYt9z0omhqIAU07B
	7aBhyeuJP7tePgszrb4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLLW-0000000D8mC-3wkt;
	Wed, 23 Dec 2026 12:21:30 +0000
Received: from mail-ej1-x630.google.com ([2a00:1450:4864:20::630])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLLP-0000000D8ZC-4BQC
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 12:21:27 +0000
Received: by mail-ej1-x630.google.com with SMTP id a640c23a62f3a-c4d28f75d62so276527766b.0
        for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 04:21:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028482; x=1798633282; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MNWWWwy4sl9EHYsC+W/kJ9B1HFX+IP0mmJ8TTaXmPbM=;
        b=I6/tSUJRphg0M2cq+2Z9dI7ObY6p8LVP7c8S4FrmlaebhSH3/DqfOsW3z7/EeJyNyO
         gSgksPKG+ioqgTXPp9BuAAUQt2huhGLYnoP/cAczFqhi7m9qBlv18aGB3ZudBQiAlisb
         Vdsv42IsRQ8yuAW8DnHiUMyI/Z+MSq3QP6AHkAttmv7Ean1aPC5wK7shHlf+8yJengIU
         M3Y9ql0bL6JTv9T3g76OnDsEfq+klIfYYDEANPbbVogZaIXJfz5ZWSbYnYBwFklVCvx2
         3bV01EatCAfO5q0Kku3IvH2u0QPyVM4pQdkcn1BVm0MFkr/iXpY4wob5s8LtWAx2o+JX
         7uoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028482; x=1798633282;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MNWWWwy4sl9EHYsC+W/kJ9B1HFX+IP0mmJ8TTaXmPbM=;
        b=xry+obEREGArP0DnBMkGYiKB5q0MY3QamzZ3f9JuGkpiTZCpdgvFSSNFKelTe8A0cK
         xH+Pg8WZ3HEos5aj9iyHgKcLJGc7fz/9yVwK8kqRAYNmdaGxEqeL5ZsAbIQK3MezUhmB
         +0ic6L+dtKNyeOzfzZcWdXr8S4Qo2h27R+PPvwzcWRtbFoAIRPd0gctMpeum45kLFJdJ
         I1bZvThyqNKmOvfE07K7oIK1xfgMrJDDKgSlCE51Ak5a1KHgSHOrurxy6h2rprUle5hF
         Elwkm6LkcPbDo7nEOA65n7+bW0vtNBjQJsF26wvut87vWarIVPJc4+zTax+9erE9kDs3
         FLEA==
X-Forwarded-Encrypted: i=1; AL+hErE1z3GORKB9YHCpf2u0UTvbxQQ7tYWCSh2zT4FQOZmByXle4LFPnYKEkP38JvlZ17vaeRP/x1M=@lists.infradead.org
X-Gm-Message-State: AB4q+uFjx20OKj+1PaUgMsCbvdQYznlVzEMs2gKMt9PhW+ENyqnrD0dJ
	JJCxI11aJmU8Hs3Z9csO82d0bmv0cEC8ceF7eLr0ARAo2YYR5GGfQl1gzeUgNcz56w==
X-Gm-Gg: AZFdTZdjAsQhNkRcGj3pkfXM/Cs5TljLoUWnNqXoC02Mwn3x38sm7DPM5wK6MQEj85U
	V10nd21lBfWUyQYZyLje5PxeQFlnjHKX7MN/9HEsToiUUuhXvyw8ycxS6WADpjxBXl2dMP2eSvw
	+zntMd+Z64Sh9uF88sD2Mm832F6FS1l/3vnY8wvDLpJTmGIIPd8nlmsYcUMbNdTYUhcUADtvv1Y
	42YvTqd1EtomecIY0Dk29MqqUJVpUL3MvQHidmhUn0CuNHlbV06JV66hQylgnhlY2BcCVX+Lkyn
	z0zl+cmCFravdquPWLj+6OriDmGXs2Y3mEBlWgTG5aRZenfaPO30KWsKj4nUyS4pCGSRSBGWzxb
	5ppEc4DC2ztplBkysNefSfU71ykf73e7/uiGVNW4jostusapbUT3HNCLAR7T33hEgn4U6GnV35P
	YWKvnMJ7AMT1A3qU7bGrKlKjEBb3F0vfQscIyNkuCwaMnEJxkwZZQrKw3lAvpB6uAq6ZwCnOZSX
	joxKLIrteJazZJHzcMCeourQu6U8PFrzcKc+9ga5Eye8+UPF9MAs1P7dzQ1GHtb0CDNzWcC/TFg
	zkHDdP+2RyQKF6/XxITxNboZEGY9XqY1lUsrNmy8MPur0g8XNUSNh8YJcZ83ZmnO9znGrEEZr+K
	HTuElG7Yn9NXLMkldq5xX+vKACdlL81plvwd939cci5oJCw/EHevuTlrHgo2aKWUb+4Xx/OvF6V
	QoKGndtEKAyIaMo2bva6Wkc74aR7Oj0v29V8oKF2P7Txe8JTsS2OVL4yUwvrnedTkoOMMXR4Auz
	p6jIc2S9AOQ4h+MZS/eN8z3rhmFrshYN2gCq5QRcVfeNRArbv5LKkj2gXFOehlftHcQkYiVtwhT
	H2QfSUKGdZy8UAE/fIdrdI/nNmqesja0qKeB0faRG7iuVYqdKJUSmvw=
X-Received: by 2002:a17:907:608d:b0:c2e:317e:d711 with SMTP id a640c23a62f3a-c59ea80edadmr329916766b.27.1798028481996;
        Wed, 23 Dec 2026 04:21:21 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm330889566b.24.2026.12.23.04.21.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:21 -0800 (PST)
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
Subject: [PATCH ath-next 4/7] wifi: ath12k: register the cooling devices without hwmon
Date: Wed, 23 Dec 2026 13:21:12 +0100
Message-ID: <9eb6225b9d454362d9b267fb2313f02ebf50e568.1798010044.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798010044.git.julius@bairaktaris.de>
References: <cover.1798010044.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_042124_058751_D8CEF931 
X-CRM114-Status: GOOD (  12.21  )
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

ath12k_thermal_register() returns before it does anything when the hwmon
core is not reachable, for example with a built-in ath12k and hwmon as a
module. The function also registers the cooling devices, which do not need
hwmon. Without them the thermal framework cannot throttle the radios.

Skip only the hwmon sensors.

Fixes: e12d2d3983ac ("wifi: ath12k: add thermal cooling device support")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/thermal.c | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/thermal.c b/drivers/net/wireless/ath/ath12k/thermal.c
index 97fc49c40ac15..55799afbc0769 100644
--- a/drivers/net/wireless/ath/ath12k/thermal.c
+++ b/drivers/net/wireless/ath/ath12k/thermal.c
@@ -229,6 +229,9 @@ static int ath12k_thermal_setup_radio(struct ath12k_base *ab, int i)
 		goto unregister_cdev;
 	}
 
+	if (!IS_REACHABLE(CONFIG_HWMON))
+		return 0;
+
 	ar->thermal.hwmon_dev =
 		hwmon_device_register_with_groups(&ar->ah->hw->wiphy->dev,
 						  "ath12k_hwmon", ar,
@@ -260,8 +263,10 @@ static void ath12k_thermal_cleanup_radio(struct ath12k_base *ab, int i)
 	if (!ar)
 		return;
 
-	hwmon_device_unregister(ar->thermal.hwmon_dev);
-	ar->thermal.hwmon_dev = NULL;
+	if (IS_REACHABLE(CONFIG_HWMON)) {
+		hwmon_device_unregister(ar->thermal.hwmon_dev);
+		ar->thermal.hwmon_dev = NULL;
+	}
 
 	scnprintf(pdev_name, sizeof(pdev_name), "cooling_device%u",
 		  ar->hw_link_id);
@@ -275,9 +280,6 @@ int ath12k_thermal_register(struct ath12k_base *ab)
 {
 	int i, ret;
 
-	if (!IS_REACHABLE(CONFIG_HWMON))
-		return 0;
-
 	for (i = 0; i < ab->num_radios; i++) {
 		ret = ath12k_thermal_setup_radio(ab, i);
 		if (ret)
@@ -296,9 +298,6 @@ void ath12k_thermal_unregister(struct ath12k_base *ab)
 {
 	int i;
 
-	if (!IS_REACHABLE(CONFIG_HWMON))
-		return;
-
 	for (i = 0; i < ab->num_radios; i++)
 		ath12k_thermal_cleanup_radio(ab, i);
 }
-- 
2.53.0


