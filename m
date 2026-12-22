Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F080E606A696
	for <ath11k@archiver.kernel.org>; Tue, 22 Dec 2026 21:30:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pBDGP6P4;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=er2jWuQ0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ygKwa3gnoPH7C8sKn7n3J7rTlaNqGDIXBmLpBMsLvzg=; b=pBDGP6P4rLb8PC
	5gnVntiPf7e+rClIHKTV4fGNpbPyUv8wQ5BtFn/XSAZzSGIhXJUI6RNm4jFK860EZol0JGPQQHYxM
	fUY0hP7yGDheUofDaQhMlVFvcX7tzVHw9/y7e+GrJdI0tH3LW98gvnUtcSxGmL9pkepj8lrOrhnyR
	oK2fLHu/GJF2xbCiBPWkco7TmnTOVogdO1E74oGdK+zV3T6vau/S2rqd1nkYHzFZBCIQqB5XNFUVR
	TghPS/MizFCtid+B4zgPEhb1jyuHrw6iOVt/zzeFdzNEqGYRBaWqMZk/E0X98P3j65/KkaY2MoKAh
	7f638oMopWZw6Gc914nA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg7Qp-0000000Bc2x-2Zi7;
	Tue, 22 Dec 2026 21:30:03 +0000
Received: from mail-ed1-x529.google.com ([2a00:1450:4864:20::529])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg7Qn-0000000Bc1I-27F8
	for ath11k@lists.infradead.org;
	Tue, 22 Dec 2026 21:30:02 +0000
Received: by mail-ed1-x529.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so1470272a12.2
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 13:30:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797974999; x=1798579799; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ygKwa3gnoPH7C8sKn7n3J7rTlaNqGDIXBmLpBMsLvzg=;
        b=er2jWuQ0Tc1fliVMWGrlKUxmEtd0H0oT1O5H+mYUs6iCbf5Tz7oSqbPoT3quoJz09E
         ocTOVzyN5uUWZQ1kPa3bfRaGOPR22HdH49ZG2dGi+CO7qOHThiq8zedU+ZvCIJETFQVJ
         1I+C3k0MRghaSFw8YjPqzdlyVNN/7Qa5KQQNxlvGGtrroa9YIAHk026Vyz4DRdwdo1YX
         INEtFzfdFxSm2Z/5Kh9lMkDEku2sqGKnRmbH3Q1r218EiNJjA7/lufVI8UpQjqn/ofgI
         wyHnQV8yA0IxaVy/+GHSRu89GcOdxVasyXnytg9ZALwyyJjv8Nl5cLRpo4LFDXKe7AS2
         agsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797974999; x=1798579799;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ygKwa3gnoPH7C8sKn7n3J7rTlaNqGDIXBmLpBMsLvzg=;
        b=ae235wkN9OLY0zyr7DpVWRV4ITTdiU9wMKZ7CWXh3GWbs2V5JRE132jWKnXQSE2MOH
         Gl0Z4d3tpHrAoPmPk3tAb6AdlZNwxW/a/mEoMJgWAX0P7gRr6P3tdLDO3V48tioYPvgX
         lgRrBa6MKbx/NWYTOSah2F9RqMXD8Eq+jPmu0349Oq7U+EIw+DCEKHm9QvG2oUC/PvpL
         lsqBi6G9xp5Y2Sfhy4p3MLHGP33NOmpwp/iR7qxN6tXSXamFNboUXwMhDjB2fGpzszZj
         oVTjzprD2Wdq7NIRAGxnbnZECxrFhlV/PGMdYnK7vxaow66A+Jf3BbCFifmGjhAj769o
         Fqvg==
X-Forwarded-Encrypted: i=1; AL+hErGqa/cTFZbJ35so3q9rgpZnpGWoAJA+WHMOWfXiEgh65fK/ve5raZ2N5sDkF2OEEeO1EN27p98=@lists.infradead.org
X-Gm-Message-State: AB4q+uE3xurjax/TIVJNBbVyfa5txMKl2Lq9tsygmwXB8xjLmWwxVCMd
	EFUENbJ4h9PHfkCUdU0XMs5ym/lnIatVnOg703Qnlga3VGSCoyWF6koThguciJGHTw==
X-Gm-Gg: AZFdTZdupMmWFciLBxZ1MF1sMy9uLrx6KHXWK4NtibFoV1iVL4pSDrrlWqA7JnxbSqh
	wKMgr1aPcUYfdFfoFCdT7JGMI1f7JJKZ9nt36nxvsZEZuIq8O28rzc7oc32+T2v5VPg/8MU+SYt
	B/FWyaOYuiOM33ePkco17pvmenuLAH9G64I+C6J4v2/Sk1/CYlPcLaaSELWVCQ6z+OMMDmRBEhS
	+EXrCQBPkHO/tT41HUqdW1+o+JuTRUFJQj3GqOZ+t5J2+ncmvOh0yXkDXuTZuLOHjBP16WiRFT+
	hvzSVUmLIMUK+ZJuvUfeSEUu1wBek79jBCPZMJQOPTjT2QH0oMY8z3+/48Zs9scuI87eNfrDJvZ
	id9mBjrExJLO4neaTuEU3MjUOsgd6jk66kgK2noeBv7q4jYbZ+CSAjY6dUqy9ch2DBf4YsrHXkw
	A2UZZwYnjH9g8uZwn6V+7iiG32OG4HZy2v0uGrQH8wa2DI6Tb2Sy8FZjM11Ese9WxA9l1v2jEEy
	pCOJqZyv6P3dKbVXJSbGh4kmrbJQUZno5AgAMXq3MhtZ3SsnqsJTq5d9y3k0IWClNAK9nvvyTxs
	5H7avzhZxvnC0f5QMxVnSKxduambnNLpdVegczLIOim+55B4RG18yECLXg1xcz0piEvCzzIL2oi
	lrGWEbi6sPZ+WZHyL1Z8Zb6eytNhOLOapL3ogOUTGyuMTkN4seb4tFL/nNbvuNnY01EkuMZQPbr
	Jxg7G1P+I1vj5C0QCsU4BHNk1U/8J/SFPROfu3xa82AlHeBL6WwT/74sv+w4hhPyhd/uxWm+vNB
	2tcB9tL43N7a37knlw6VymLO9y+OzBl3hv8rGMtN6/KFWpjq9NT5cWDQPvnyvhrZYqucOQRAe/g
	E6SRC6a1wkQhIzEcv3HScqWdZt6dCS6ikoAOPm8yuGpVfGK8H7sE
X-Received: by 2002:a05:6402:1e90:b0:6bc:5423:2976 with SMTP id 4fb4d7f45d1cf-6d2fcc616c2mr1938555a12.2.1797974999585;
        Tue, 22 Dec 2026 13:29:59 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d3f3ae0924sm388995a12.8.2026.12.22.13.29.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:29:58 -0800 (PST)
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
Subject: [PATCH ath-next 1/2] dt-bindings: net: wireless: ath11k: describe the nvmem cells
Date: Tue, 22 Dec 2026 22:29:53 +0100
Message-ID: <20261222212954.1594349-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222212954.1594349-1-julius@bairaktaris.de>
References: <20261222212954.1594349-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_133001_589918_35ED9E51 
X-CRM114-Status: UNSURE (   7.68  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The calibration data of the AHB radios is in a flash partition on many
boards. Describe it as an nvmem cell named "calibration", the name that
qcom,ath10k.yaml uses for the same data.

ath11k already takes its MAC address from a "mac-address" cell through
device_get_mac_address(). List that one as well.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 .../bindings/net/wireless/qcom,ath11k.yaml         | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/wireless/qcom,ath11k.yaml b/Documentation/devicetree/bindings/net/wireless/qcom,ath11k.yaml
index 929a3d60aaefe..35d4c0bc7f922 100644
--- a/Documentation/devicetree/bindings/net/wireless/qcom,ath11k.yaml
+++ b/Documentation/devicetree/bindings/net/wireless/qcom,ath11k.yaml
@@ -73,6 +73,20 @@ properties:
 
   ieee80211-freq-limit: true
 
+  nvmem-cells:
+    minItems: 1
+    maxItems: 2
+    description:
+      References to nvmem cells for MAC address and/or calibration data.
+
+  nvmem-cell-names:
+    minItems: 1
+    maxItems: 2
+    items:
+      enum:
+        - mac-address
+        - calibration
+
   wifi-firmware:
     type: object
     description: |
-- 
2.53.0


