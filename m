Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797494709;
	b=Ke0HWvMby4fAe2EKa3urR+PMJqGikzTrHfuhx1cojuwJLPJV4/RlcnXSgVBd0Ni8jl/r
	 HWCYfhrOXVJp+Q/abZ2dMIMFzYY8yNakP5udLGKkkxtoEMtfNUlYiG3Wle35fRpRs+f6S
	 P7kEGe92fnxTu+sx2b1vJwQmnN0ro+k98baKulw30r/LAhsfFhcKzksBmdx6TySfLXCd1
	 KfBmvDvj+WlungsmVzWlsa3YQFzNlHys1pYchEXA1Jr7LJrJwNuFkOsO2nmR8YNZ26Wto
	 gzpdbY9hEcGhnmR508q/QSFq+eJ3JZrzJCOIrDK+4zDj6AzFvTF87C7R+dGZzj8bcKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797494709;
	h=Received:DKIM-Signature:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-SA-Exim-Connect-IP:X-SA-Exim-Rcpt-To:X-SA-Exim-Mail-From:
	 X-SA-Exim-Scanned;
	bh=krIsAKs4cXVIepCdfQcq++kmlzHCOM9t2VWl7abku2g=;
	b=kOxDvkcY3m2BHVLopJxHZ6dJL+6IUuQpYnDnlksQAxTaQtW7bRTOtOHPe8lOYm3c5by+
	 GUiTGzHNX5Qup7nQVDhSmHjTUVaN9EulzEdTXLgtcMF0V5l6pvlhsTix2mIBlqx18gy5D
	 pktz0gyzeim9+69Lj2TEJRFlsvYGPtDcbFDOXEx1talV4qVUk4i7Hnc+oSg6wzqj7kaxf
	 yGOoIrviDMew+ZYikJcj0u3tQOPGkTHBllMmU/IdLbPrIbnluNcjxzwTEe+K7Udui+eKw
	 FtCZvYIU74zQnS93qqsbympq0v+/zebvJCLOjrrvGHyBfYbfjdcr9aABha2X16wywdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZTvbby+S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 357F2606A32C;
	Thu, 17 Dec 2026 08:05:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZTvbby+S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E9CC31F00936;
	Thu, 17 Dec 2026 08:05:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797494709;
	bh=krIsAKs4cXVIepCdfQcq++kmlzHCOM9t2VWl7abku2g=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=ZTvbby+SvqWKATBbZzUph3DfuBBG2o+TzkE8Pdnt9aJOVyG0veidJsbIP9iyielpV
	 SWfKzaXzCRwxRcKLuCxvl/T949eQ7z4PRNt9E1cjk0To3pGvyMIj3FeZZ6mtWSRD1u
	 eltXSpJVW/8JsHxeftVwP8PHF+/fVXjbTuLJqhIEs6XNChlg6lI/roNekUNfMsHOZT
	 KyDuklS0db78BZissb1bPGFZsYTevkEZkqFO94OiQbpkUMFLWb8MxLr51eRAZ0qzka
	 b1uUNR+d0AfxnI18wfM6L7yDvxJzE61vE3EATFyMIv4+oVPJTjcxa55ZgAWUMwE4tz
	 prwRfaNis8jyw==
Received: from sofa.misterjones.org ([185.219.108.64] helo=goblin-girl.misterjones.org)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xe6U5-0000000CVIC-3z56;
	Thu, 17 Dec 2026 08:05:06 +0000
Date: Thu, 17 Dec 2026 08:05:05 +0000
Message-ID: <8633rwuyby.wl-maz@kernel.org>
From: Marc Zyngier <maz@kernel.org>
To: Sean Christopherson <seanjc@google.com>
Cc: Dmytro Maluka <dmaluka@chromium.org>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Amit Machhiwal <amachhiw@linux.ibm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Colton Lewis <coltonlewis@google.com>,
	Eric Auger <eauger@redhat.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Gautam Menghani <gautam@linux.ibm.com>,
	Gavin Shan <gshan@redhat.com>,
	Gokul K <gokul02k@gmail.com>,
	Hemanth Selam <hemanth.selam@gmail.com>,
	Hiroyuki Katsura <hk590@cam.ac.uk>,
	Itaru Kitayama <itaru.kitayama@fujitsu.com>,
	Jack Thomson <jackabt@amazon.com>,
	Jiaqi Yan <jiaqiyan@google.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Jonathan Davies <jonathan.davies@nutanix.com>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	Leonardo Bras <leo.bras@arm.com>,
	Like Xu <likexu@tencent.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Mark Brown <broonie@kernel.org>,
	Nina Schoetterl-Glausch <nsg@linux.ibm.com>,
	Oliver Upton <oupton@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Sascha Bischoff <sascha.bischoff@arm.com>,
	Sebastian Ene <sebastianene@google.com>,
	Sebastian Ott <sebott@redhat.com>,
	Shen Yongchao <grayhat@foxmail.com>,
	Shuai Xue <xueshuai@linux.alibaba.com>,
	Stefan Teodorescu <fane@google.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Steven Price <steven.price@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Tharit Tangkijwanichakul <tharitt97@gmail.com>,
	Vincent Donnefort <vdonnefort@google.com>,
	Wang Han <wanghan@linux.alibaba.com>,
	Wei-Lin Chang <weilin.chang@arm.com>,
	Will Deacon <will@kernel.org>,
	Yuan Yao <yaoyuan@linux.alibaba.com>,
	Zenghui Yu <zenghui.yu@linux.dev>,
	Zenghui Yu <yuzenghui@huawei.com>,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org,
	Chuanxiao Dong <chuanxiao.dong@intel.com>,
	Grzegorz Jaszczyk <jaszczyk@chromium.org>,
	Vineeth Pillai <vineeth@bitbyteword.org>,
	Aashish Sharma <aashish@aashishsharma.net>
Subject: Re: [GIT PULL] KVM/arm64 updates for Linux 7.4
In-Reply-To: <ayMRkl6no-xIeC3V@seanjc-mac.roam.internal>
References: <20261014162126.964330-1-maz@kernel.org>
	<CABgObfYVHtFGopM=vCY2vt2N-CON=_5BN4YFiZknwvyrgP5mfw@mail.gmail.com>
	<86qzhs1ay2.wl-maz@kernel.org>
	<CABgObfbkbEY_MuD7Y=Y1GYSrHjp=nKfE8-Vy+QHqKMyCVurJ9Q@mail.gmail.com>
	<86pkxc1acv.wl-maz@kernel.org>
	<ayLFJ7nnvZYeYCsR@google.com>
	<874iccoq1m.wl-maz@kernel.org>
	<ayMRkl6no-xIeC3V@seanjc-mac.roam.internal>
User-Agent: Wanderlust/2.15.9 (Almost Unreal) SEMI-EPG/1.14.7 (Harue)
 FLIM-LB/1.14.9 (=?UTF-8?B?R29qxY0=?=) APEL-LB/10.8 EasyPG/1.0.0 Emacs/30.1
 (aarch64-unknown-linux-gnu) MULE/6.0 (HANACHIRUSATO)
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0 (generated by SEMI-EPG 1.14.7 - "Harue")
Content-Type: text/plain; charset=US-ASCII
X-SA-Exim-Connect-IP: 185.219.108.64
X-SA-Exim-Rcpt-To: seanjc@google.com, dmaluka@chromium.org, pbonzini@redhat.com, amachhiw@linux.ibm.com, catalin.marinas@arm.com, coltonlewis@google.com, eauger@redhat.com, fuad.tabba@linux.dev, gautam@linux.ibm.com, gshan@redhat.com, gokul02k@gmail.com, hemanth.selam@gmail.com, hk590@cam.ac.uk, itaru.kitayama@fujitsu.com, jackabt@amazon.com, jiaqiyan@google.com, joey.gouly@arm.com, jonathan.cameron@oss.qualcomm.com, jonathan.davies@nutanix.com, kmehltretter@gmail.com, leo.bras@arm.com, likexu@tencent.com, ljs@kernel.org, broonie@kernel.org, nsg@linux.ibm.com, oupton@kernel.org, rdunlap@infradead.org, sascha.bischoff@arm.com, sebastianene@google.com, sebott@redhat.com, grayhat@foxmail.com, xueshuai@linux.alibaba.com, fane@google.com, seiden@linux.ibm.com, steven.price@arm.com, rostedt@goodmis.org, suzuki.poulose@arm.com, tharitt97@gmail.com, vdonnefort@google.com, wanghan@linux.alibaba.com, weilin.chang@arm.com, will@kernel.org, yaoyuan@linux.alibaba.com, zenghui.yu@linux.dev, yuzeng
 hui@huawei.com, kvmarm@lists.linux.dev, linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, chuanxiao.dong@intel.com, jaszczyk@chromium.org, vineeth@bitbyteword.org, aashish@aashishsharma.net
X-SA-Exim-Mail-From: maz@kernel.org
X-SA-Exim-Scanned: No (on disco-boy.misterjones.org); SAEximRunCond expanded to false

On Wed, 16 Dec 2026 22:32:50 +0000,
Sean Christopherson <seanjc@google.com> wrote:
> 
> On Wed, Dec 16, 2026, Marc Zyngier wrote:
> >
> > Sorry, but I can't bring myself to care about lesser architectures ;-)
> 
> LOL, love you too Marc :-)

Hey, for once, there is something that works (sort of) better on my
shitty architecture than on yours. I'm not going to hold back! :D

Happy holiday!

	M.

-- 
Without deviation from the norm, progress is not possible.
