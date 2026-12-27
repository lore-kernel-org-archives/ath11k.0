Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EA88606A697
	for <ath11k@archiver.kernel.org>; Sun, 27 Dec 2026 18:54:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Tp2dRTHU;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CFJ5wVlL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=edef5e0x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DWE4iC5OOK8CKVZfPNuXHKu0CJYRiXh+CbtvVVWz+wY=; b=Tp2dRTHUD5SgUw
	N+B4yA4CmpB7MCkc/VlV5HhO+BJohD/ha44aL2mrcXjyNmZoH0QS3VfgdW2K2Pw91dlukIE9Bhptv
	/KkapGW/Vuf7oWRiUqWdM8RqBZfzww33mtmI974zuzZqn50GqIrNTgS9JCyn+sQaMsuBuZGovhIKf
	ILEXPaIr8n57wuVJ2Vy4N+hkIevigIM7czTx2a5QYNCFnxZeqwUS6aRVnOzVPvHz+tbXVJyxgmBQY
	p0UFgqFm7MzwjqFl/of7Y4FXaZoywdRqtgyvO1PRhH+HErjbX0PP+H/jtSG/zNq+krEhdLISXIC4y
	ZFeANacnvLYFsSwyfs0Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhtOD-00000001Dqv-3ulo;
	Sun, 27 Dec 2026 18:54:41 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhtO8-00000001Dmz-1FhV
	for ath11k@lists.infradead.org;
	Sun, 27 Dec 2026 18:54:40 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BRBlVKd693661
	for <ath11k@lists.infradead.org>; Sun, 27 Dec 2026 18:54:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DWE4iC5OOK8CKVZfPNuXHKu0CJYRiXh+CbtvVVWz+wY=; b=CFJ5wVlL8dhx4Cww
	TI20g3e7dl7FLxDv185qBbcmHEuV6A88pL9f7qQSsdMJgb/Nk70hE8iU9hyveT+j
	YcbkM0zpWPNw/noQmECM572kFGbbN4DvwUuA8wpO6FD/DXUNyK0kJJff/8zf2eBs
	663CZGUQOIDDEMnFD++pnRsKbX926hW2KuwFeqdJWqwy6CuEavembS6q1iu0Xjo5
	JnAtn/56cDBo7eyqW+ciYU0AMhBcMHIvI67mLd3R1NHYx091OgdOOhcUlFy4Z8Gt
	9QOGtbytCbO2cmoyFdkQkmaAUE1MCCwjL/BNEoW794Nhs8wAgy2NpiO1HZDBSrZw
	xeeJrQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4hrk3q8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath11k@lists.infradead.org>; Sun, 27 Dec 2026 18:54:35 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f32050e72so35981585a.1
        for <ath11k@lists.infradead.org>; Sun, 27 Dec 2026 10:54:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798397675; x=1799002475; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DWE4iC5OOK8CKVZfPNuXHKu0CJYRiXh+CbtvVVWz+wY=;
        b=edef5e0xiDlz8QG98u93m+PUj9upWAVsL6OCbWGOO+H74fJkrGNqozvOZktpZANcsH
         6S2NBrFwlwNiNTyd351RiNd+UqhP08XMimcEl6U4XuBBmMowDFpyBAK4oRE2CyeALH17
         gvH0YBagK9mFcqpAP/dV+5mDIhb8yLRDlPk0+Zsjq90GSsxYSmXmcN8PWdsKNEU1WbBs
         vaZkTezOxIyHMp/GmR6zNMZ0IzKrchcKF7M8oiincxxig8rwMIR9+FAwOM5qoUmkUx2t
         MBs0gYEBkud54/LpHre0l/MBP0PZKgFsh5tJ83LDZ7yCXJHCnhtGlzc75ROuuBVGgDum
         CIcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798397675; x=1799002475;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DWE4iC5OOK8CKVZfPNuXHKu0CJYRiXh+CbtvVVWz+wY=;
        b=V75A2A593M+gGrxeo3h7KUqGoZtqTdkx48RaB5FzAX0J1r7o99r66Oxbv473e1x7lT
         ZiydWPj8E5PKZ6E10KLyxHQrJ/4j7HBhMdzZTZblelpfE1b1A9V/nErdfZL3DJAgo948
         O8O2Hs7nyzZEEWuSkenY2ySv8ppQZ0TtbiwI8Srs0dZYo71Q8mi64YnTqMw1yhSdCE20
         1a4F1fHcbDRFgjwth7jlKhaeqw5TN3zcbWVrXNkWDBxPt43qexIgiy0wWhMDt5bGpuMS
         U+3hShOucH1w/m2PSGDUQethS3wZBPcMuHmMOcKk4KUqB7d76FnoAZdmFdS6bzBjMDNp
         n+xA==
X-Forwarded-Encrypted: i=1; AL+hErEEVGivLbziBNKU1/iPSzTJ4cu/9rklCEGx6cTNnWuYZEZmV6n6rRzGmIFAbrF1DRyFXM1/5nw=@lists.infradead.org
X-Gm-Message-State: AB4q+uHtSDugKseOH7Rg215MnTM2FfhI8RldjtBG994ZuzDxobvc9B8T
	12h5NlJhdZK7uQZoBM8RlbW+lHoH96P3w2JDiSwmv7bJCyPWsSzkZxb9uj+smuqoA9QS69oOjvD
	gsmZOWfm5xqHj79EzppAxXBO8sMhxHnsktXfaBqhtuBJiZlmuAFlckqwm0W5M+BZJ
X-Gm-Gg: AZFdTZfZjOA4+F14pgkENuUyE44DEzewAQNQ0BH+8ziJvGpx7AvupJzgpE7vRlrn8ba
	lqgnE/sVmAv2d1W7rhLSLTkfwFihWTJ1yuEaQe8Rkg3uK64MU/AReZTO/wGrhqUegxgl5wJUaVx
	XMaMtvA1Mjg6cstWtI5JrtxrlxlfHl9/m3Sz7qoye2pJbkqonxhEM9W+VFCAw1Xl1auc5YvEHI8
	pPiug1MJuMyji98LCFy/MZUaogyefdL8LF7a2e4bCAWfZs+knplSQSBpJ0RErUFazMggDYqLBPA
	umHvEkSX4xT8lkB/miMpUa6Mh1lJNYpEHDWHFoI7wEvlheDsUf8LWXdVkgclgynnxpA5QurgSJk
	VCFx9ZwqpTnqrr/fvSFUeZf6bpe98OJcvz14YiTqYuMNKxV+SygdsHNinWu9PNscfyKjUNhx1kG
	BATJTJnltzzl4ZjJO75WRvovxZlcqWVivsOFSBAFmznaCujB2Xct/46QNDxVyjNaggIkIdiICw
X-Received: by 2002:a05:620a:44ca:b0:94c:a27a:6006 with SMTP id af79cd13be357-956292640dbmr3266737185a.1.1798397674883;
        Sun, 27 Dec 2026 10:54:34 -0800 (PST)
X-Received: by 2002:a05:620a:44ca:b0:94c:a27a:6006 with SMTP id af79cd13be357-956292640dbmr3266734085a.1.1798397674465;
        Sun, 27 Dec 2026 10:54:34 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b27baf0sm61430941fa.16.2026.12.27.10.54.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:54:33 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 20:54:03 +0200
Subject: [PATCH v3 2/5] regulator: dt-bindings: qcom,qca6390-pmu: document
 WCN6851
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261227-sm8350-wifi-v3-2-855d557c8922@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1118;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=kp2cEs3gvYn2l/j6FJ5knb6J6fzCy8eVhPFz/NZQNm0=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMV7ROrB26MEHxbddAwc+9rcafCXdVkje4Lz5i
 J0sF19fEDmJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazFe0QAKCRCLPIo+Aiko
 1cfsCACrCt1+S/5P4RMVCR8iB3PXHrc35jYeWKsR3Lxx7UynZR4k6TW8QBC+43Giq4LluXsWNMC
 Nt1VAiZaDSN6XaFYCKiVphT9ywWkfIl6/q2aeek8bzua29yFKn4dxOj3BPHBKTivkzyeeuWvjqu
 DD22xJEtDWJE1VQYS1x84p9L+RAhtCnBo37pBn58+4s3UsFiyPwVCYsffSo6xMdBKhku5Vl+1Do
 oNGlZiLZMvVQvPv/WWpbX0hK9MpuSvRAPDFog7C6IVTwBAMrSVmsPq6KR1xPmCMnou/zHX0NaRN
 RRf6CFX79EotkW8ERQEwr1iU5sfU/2QgwVudRWNkc5E0xj40
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=OfoNnRTY c=1 sm=1 tr=0 ts=6b315eeb cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=_jZoHPq4qSgluh34qd0A:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: 57XqQIOdw0eIeQJayErNP0IYFb2bZ94x
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA3NSBTYWx0ZWRfXwv7Loc9bwKW5
 mAtRrqBV/9rkqIBhX6tmDSEd7QIorWWQp4cnujaHoqsdL5nQ77aoHOcSQkOd0dv2mBE/L+k3k7v
 s9r5SLoS0f7mPvBwn2JfaZWFrN7RtZQ=
X-Proofpoint-ORIG-GUID: 57XqQIOdw0eIeQJayErNP0IYFb2bZ94x
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA3NSBTYWx0ZWRfX0t3zE5/SUKuh
 GI+1amn8FW4d+RsR/a2vr90ubIa/j4aoV4ysD+1DPtF648sx1rbU3gregd+q4Npyo9zqval6ukD
 +kxoMfbwf6NGO1cigs0r5uB131iCGFS7eKNZ07FeDbN6o76HMig9zOG+5cOoQYNRKfqh5Vf4PYJ
 Cn2W0/KQ6dhDi5f+Mu0d27hIxDJQ9KBl4cvOLCsZCaBjIGeRorW7IbLd0DNlSUGJidxO49MDwsf
 KjAe6/KsLGud46ZdVt08NFdaeRVBhRj9rv5vA3AGc98ZtygF974wxg7+vLD64Zc7GuWFj4n543N
 uG4Sw7zj6J19AzpTz19XTkezQ8epYxKtL+Pmy2sDVCqZDwknhmbpYNyykIferbp2c6qTOUm1OFu
 rNxWtbsywLX3+RNKAHFx+RnHHigL1eR4mFRjFM+plRsDN8K/UDXX/7sEeeZr6wK820UD2q40S0X
 ecCvVj7r9/9fKTxt8gQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 impostorscore=0 spamscore=0 adultscore=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270075
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_105436_492652_D41BE816 
X-CRM114-Status: GOOD (  10.14  )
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
 Documentation/devicetree/bindings/regulator/qcom,qca6390-pmu.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/regulator/qcom,qca6390-pmu.yaml b/Documentation/devicetree/bindings/regulator/qcom,qca6390-pmu.yaml
index 105174df7df2..3d3c6fa7ecbc 100644
--- a/Documentation/devicetree/bindings/regulator/qcom,qca6390-pmu.yaml
+++ b/Documentation/devicetree/bindings/regulator/qcom,qca6390-pmu.yaml
@@ -21,6 +21,10 @@ properties:
           - enum:
               - qcom,wcn6755-pmu
           - const: qcom,wcn6750-pmu
+      - items:
+          - enum:
+              - qcom,wcn6851-pmu
+          - const: qcom,wcn6855-pmu
 
       - enum:
           - qcom,qca6390-pmu

-- 
2.47.3


