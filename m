Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9F4F606A320
	for <ath11k@archiver.kernel.org>; Sun, 27 Dec 2026 18:54:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1M32HEx4;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ahjaAq9B;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ffi8Hg1Y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vgdLBJ0EbStTp6pSJbK5UGr/XaUV3uKGMqeKoovfW9w=; b=1M32HEx4n7FBkV
	/BxD2z65lE16rn9pKm5qJVGAt3RC9rbXIdn57S8418UDVgMYaOIitd7CrSKaY0HKo72dpL7YM5XYN
	yFlOOBdFAkjsiVGTf8yQTIWDFm9Oryb2PJUJn+6QvDbO5NFwAODxUUy5IlboXZFYvVLK6Y/aB4zNh
	yfX6za05sHtsmprWBZxDXN8JJPInMcGuqJz9omisk8rbNtXCV/2pzqTy47F/MrqG1LXLC7hJT9DdE
	DgA3KngW9bVKssB59AIxWG9JHeoYBIEfVZzTbm7DGdtf93UHQ1RK9DgSOzOTG/SHduq1gTUd/VHxy
	W+t9A7dUGZrM6bvbctVA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhtOH-00000001DtV-1DjY;
	Sun, 27 Dec 2026 18:54:45 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhtOA-00000001DoZ-0Qn5
	for ath11k@lists.infradead.org;
	Sun, 27 Dec 2026 18:54:41 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BRBlVKf693661
	for <ath11k@lists.infradead.org>; Sun, 27 Dec 2026 18:54:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vgdLBJ0EbStTp6pSJbK5UGr/XaUV3uKGMqeKoovfW9w=; b=ahjaAq9Bx7NYpESB
	utOQ9BMIOOp2AQSlpQ6YlPoMXj/endcmwl/zJG66Dv2naPkESQ9/5h7nm2F+sLQg
	W0fgtetqiMk6p39BRHSu9zhzZa0LbgEPkUv4BCFtyhomP9MyRA0kYIQa6vRyKvJ/
	ojIzPJLEHjtBbGvRh36bBOlS64pkj2h5JC3Bl6qVj+oh6CZCAI9+YRUwo/QVfvsJ
	Dj608/xTj57vdZz3+0vo4Lia8poQjbTzP8N4oBaeM6UtNLCbM2Nq3xpJttLLHUjR
	hjQTDQZ/vUeqTEup1DeM2Iv26l1I7z1Mz3AsSGKFJUF792v38eakmximqwX6hVsJ
	skUAOg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4hrk3qk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath11k@lists.infradead.org>; Sun, 27 Dec 2026 18:54:37 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94b075c37beso1118138585a.1
        for <ath11k@lists.infradead.org>; Sun, 27 Dec 2026 10:54:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798397677; x=1799002477; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vgdLBJ0EbStTp6pSJbK5UGr/XaUV3uKGMqeKoovfW9w=;
        b=Ffi8Hg1YqmMuVkSiKvdcwa3MSk7L56P5mBtEDBQD3sDCCI2kTQCt5F1p1J+/FfoJCE
         N+Ez20OKuAUBe7ZgxbnO/PIJk1DzySZFVMCTqvy7PEtA9YpVDTMurEpkiBzYmfJqQFeV
         c3MgJOM9LtAmienlUuArJuy8U1EV/bWAYsbj+xbayeUP3oKyU7Aj4I2Zcg/25CA7OEhF
         BpMY+QWbtqjk7VmAURq5wI9Yw7pQpk6cF5VbokEdwE6cSpt10UpbYKtRtcWcFCuGq66w
         Kd/r/JcUwRkQIYCyJgXl/QrPMq2xBFTf+Alog1Xny3ihbvow7NVbopvoc/rsFaUmA8gP
         dnhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798397677; x=1799002477;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vgdLBJ0EbStTp6pSJbK5UGr/XaUV3uKGMqeKoovfW9w=;
        b=i5GClCBRWDVypWLArXs+ryVNRltiVKI1XiaWL54bBSrsb8JZ9ZfdjhNLVKLnET4SUB
         Ia2K5mAltRzUSfk29/uX6dLWbOE+F8MBZVwSHJm6M9sgMLJtgL1o0rvPsscRw+x+9Jtm
         MtpAy+NUaR2vweVVtQLJF2oyUcjWURvRxrbIad6V9GoVawqHX5vIGZdYglBXkaV9+IKj
         DnMsz0olwHAP9/WB8wX6Q65IOlWqCpspQHIptzi1S9twx9qmnqic0LeNqGXIDO0hy17Z
         RdN6+/N/BZIBIv7zhBR5IvJwpfpxu3FQHdwdV6rLQGYwzY+ebMaev7d1YTOsOTfI+4r7
         AQHw==
X-Forwarded-Encrypted: i=1; AL+hErGRqsF7DcFrqrwTtx9OsJrqhLlTDBrfhOjaoAKQ7Jj9T+Zzfb4oePkZzSTtH3Fwy1pzXOc7v/A=@lists.infradead.org
X-Gm-Message-State: AB4q+uGBfLtRfWGv5XLMh/FzTAUBey2blkr6QCBglzS5sTVnsSv0QYZB
	oSXDu1cpuUUoR2MGcjGmkZoDtkIzpbrF0cAR2eMXON/4zt6isiYKw5wEPxcd9FCrw017+zzkaL3
	gKm3ybo7F/paJZMsIhpDHTfyn8Yx96A5PSEHPuHtrEyOocLAuH8YoRYDgRhPzTroo
X-Gm-Gg: AZFdTZd92Tfsx/mtbl5wPOB9trOSwDQFc01EXay+k1VMQ4Ni4bc6wVQKYg17HHOuSC2
	Cxz5U20VvMcr3tzUFjrpmtBdJtNbThyrW3hVtE0wOoUIdTFAMfYw/o79G3tF6Ei5fChtbmcfNb6
	ezxb+/PeCGXuNipqKO5Wxj4x1VyqZM6py1XOC1gmGp/uxhxN16msTCxKdY2CwILKxUj7TXdM8H0
	d/OqZAUwz7BgGZhkqvaaTObVu/jpcgaXAkQdmJbav4M4pq2SYV8W37Av0W4rlHALXohozy0ePkm
	vNo5WETwiV3bSBgInqthkmZJtwbhIx936+0n9gBq01RkgtsF92sNQ9McFmoCZR6D0sLgt0M0hqr
	Xo7lpw43vXNzK0RPJQ0PQ9I0ZcbWriJk9h1a78IBHW+yQQ0TAf8JiunheYsD66VIhvJ6H8DhhVX
	rDwmooR8ZomtKgAetNhHEJrgEFFAklfxjiRFcjfwB3fN6Xf02uYK27Owmj2QJ19yJmaBzJDxdQ
X-Received: by 2002:a05:620a:44c8:b0:946:1219:89ee with SMTP id af79cd13be357-9562c8bc960mr3242190385a.45.1798397676571;
        Sun, 27 Dec 2026 10:54:36 -0800 (PST)
X-Received: by 2002:a05:620a:44c8:b0:946:1219:89ee with SMTP id af79cd13be357-9562c8bc960mr3242186485a.45.1798397676078;
        Sun, 27 Dec 2026 10:54:36 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b27baf0sm61430941fa.16.2026.12.27.10.54.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:54:34 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 20:54:04 +0200
Subject: [PATCH v3 3/5] dt-bindings: bluetooth: qcom,wcn6855-bt: document
 WCN6851
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261227-sm8350-wifi-v3-3-855d557c8922@oss.qualcomm.com>
References: <20261227-sm8350-wifi-v3-0-855d557c8922@oss.qualcomm.com>
In-Reply-To: <20261227-sm8350-wifi-v3-0-855d557c8922@oss.qualcomm.com>
To: Rob Herring <robh@kernel.org>, Jeff Johnson <jjohnson@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Balakrishna Godavarthi <quic_bgodavar@quicinc.com>,
        Rocky Liao <quic_rjliao@quicinc.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        devicetree@vger.kernel.org, linux-bluetooth@vger.kernel.org,
        Demeter Barna <me@fromdisposition.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1158;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=PUZXTxzHbTabsE4dNNp05cz71cy2QmWQQZJQ2IaC2uE=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMV7Ur4+19zN3U8ITDW34EPnkQezj2aj2tRdkP
 O/Y5Q2oEwOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazFe1AAKCRCLPIo+Aiko
 1aNeB/0QfL83nYdbF9LRSRNEBHPB40ii7eZaP9ONcJ1JfTBrZ/HzoRiR0sAbslIv9o/MhclVSlY
 /ryDlFBf3WWE/4v1H7JmzB+zQBteKNmf4YDlx54jQM5YN/D3mbtCyOko0CrAOjdMCCrEplQIZ7i
 qOMOLMHt/Yi5qIkkwwlyrOrXQuRt7JakJui2yEE7c3+ChrkILjv/1oe38fzb3Y+skI8ogaQMtkz
 339tzI781dmlhmXcuGb1toDljWMbO/3celsVNglt0u1QAjTKGTNmUrL1s/QYttn7EFrkf6pMlEo
 cuDpBw7WSCWpshU0tXDrEUShQkablZgJjxkNxMWTx2RsLWen
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=OfoNnRTY c=1 sm=1 tr=0 ts=6b315eed cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=dvh2RpXz9-UaKh2pYLIA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: KVPqJLMAojQUO8cw41tsNW7wP9dwWjTo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA3NSBTYWx0ZWRfX9DHusmKSwotu
 gfImtvz7E2CzIAQNHSNKYga72+R2naqgjLvfTQmgEkPmaCOHjAvSr3PZqQXa43pZcY7cq4q05zj
 Cv0IgSaUGxhwi9bANpZQjhnEGkOJhDA=
X-Proofpoint-ORIG-GUID: KVPqJLMAojQUO8cw41tsNW7wP9dwWjTo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA3NSBTYWx0ZWRfX527SwRoWovYL
 3J/KVZ7SsClI82qLlqCB3QXDNNiUjXR+qWA/WufJOQdQKrhD6esRK1Aka1iumBEytqOnyu8s22e
 hSwreNEtnjDXl0qPqd4d+i8IGNs2tyKXr3/Jl/NqdsVlTCbDO1N3msGRG1Z+kkWkgdVZdEe9gyK
 8/bi40tty3y9ni1h/Mns1Z6CVkB8dr25J1P+YQncrO/Or+Vi21W7jQxi37OOGp8nolEkKDSEoJ9
 unTvgYAvvb0iHz7N4PWGV1ldPPbwf6bZ3Lhiqmw/z0JX/s4QXrfxRmBuCwSFJoKxT4yy1awtfvM
 3h27Gv3byE01xDo4zvr/EUNOGcqn1AQpcxhIvmW7LoSboLoiAMwdpiGLiHSo3kUcWXeDdDtvi1N
 L5zIdmiLeQpIkZZtY9/aDVbxASTLujLWAFvAjc2k5CMvmXFwLTpB+ACvWb+2Xq6WoIqDa3lSFB3
 Z4zMyjQXnbLUOnr60ng==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 impostorscore=0 spamscore=0 adultscore=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270075
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_105438_256047_72D8ADE5 
X-CRM114-Status: GOOD (  10.90  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

WCN6851 is an earlier version of WCN6855 WiFi/BT chip, compatible with
it. Add a device-specific compat string with the fallback to WCN6855
one.

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../devicetree/bindings/net/bluetooth/qcom,wcn6855-bt.yaml        | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/net/bluetooth/qcom,wcn6855-bt.yaml b/Documentation/devicetree/bindings/net/bluetooth/qcom,wcn6855-bt.yaml
index 0beda26ae8bb..ec766f40a042 100644
--- a/Documentation/devicetree/bindings/net/bluetooth/qcom,wcn6855-bt.yaml
+++ b/Documentation/devicetree/bindings/net/bluetooth/qcom,wcn6855-bt.yaml
@@ -13,8 +13,12 @@ maintainers:
 
 properties:
   compatible:
-    enum:
-      - qcom,wcn6855-bt
+    oneOf:
+      - items:
+          - const: qcom,wcn6851-bt
+          - const: qcom,wcn6855-bt
+      - enum:
+          - qcom,wcn6855-bt
 
   enable-gpios:
     maxItems: 1

-- 
2.47.3


