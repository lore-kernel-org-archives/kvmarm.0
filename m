Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386840;
	b=p9TtrJ1K9B0jAXonVAjARBJLZyb7n0IUwiXtkg1WiyocJyq5VEUTnxZtjh2QpjrgkMrG
	 I04cbQZ5xP+cvzQzaF/xtvW2ybQHCyryp1Bpekiqjcd8tyrUiGEJMbGKfpr8pJ/Q2Mey2
	 ssf6Ow7bNcXRU19+Ik8Fg4BobsBSAXf8NpXaWFdyuwBH7ffhHsW/Rsc2tyGRDenPb4nWI
	 y+7cJE8nIx48l/RXF7uEnogQ4GG4DWZuecGUsfWTlaWmo1uxgL4k0SQE314n28kloRqhg
	 OEsrT+bPiHtwG0HYmRYUrhT7Cw6SKlHvA1kXlEgHvumbTcdMoFHsl5fZmcZCTSY1MCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386840;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=XBoz6k2mrjrhAPRhOg/RWGnSSOtvfti12mW1avqUaGw=;
	b=tSgJNkmULDdYjGDug27wjxK8IPkmyB/Gl77e2BKHeHvIVXCMAa8c3kcvHYcUVtPhfkQ0
	 H95eFWP/e7OSHjqX0xySlJLzx3NRD7tOiDWNO0+JXdY9CMVp7IRvMlVDOF2gNj/w4Qrn/
	 fX+RjhiAbmTsTKocEKSJgNzRwwtQ6bM8KnARTx/swiE5764XxLhdIOr5ev0Us6fqMK9tc
	 /XY1MTbw2VDoc3boYBB7JnWcS77i+XwCK63jeOyAB4dP3bVELLL2dx7bO89P6SxfQhPYP
	 lvkawfOXbIveyCTcfo/vzQCmbJW9Fajs2xkrNU6JdVdTNfr6B7COT7v3sY+IsGuZODg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=WCSu6hPK;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E9E1C606A32C
	for <kvmarm@lists.linux.dev>; Fri,  4 Dec 2026 12:20:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9E1C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=WCSu6hPK
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 2A0DD1477;
	Fri,  4 Dec 2026 04:20:35 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 8B29F3F86F;
	Fri,  4 Dec 2026 04:20:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796386837; bh=ENCDSbm3MO5Rk+ZBy12w8GyLTMOX700D1p7myfKpq8A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=WCSu6hPKu1LoQgUzK7CHl58qn8kWt2D3iUXBGHo2gMgeaeRYmwzELM7nVWRJlPelr
	 m3J6Qrls25vTfzDJIkXUu/sPg+/yV8OZhfzXLFMlnhx1HA/XjzyM+R84tTNCc0qQwj
	 c5UYpW1zR0nwzD4qQzlPFhanEVW2G/5CFRqSYuLc=
Date: Fri, 4 Dec 2026 12:20:35 +0000
From: Leo Yan <leo.yan@arm.com>
To: James Clark <james.clark@linaro.org>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Colton Lewis <coltonlewis@google.com>,
	linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev,
	kvm@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH] KVM: arm64: selftests: Pin vpmu_counter_access to one CPU
Message-ID: <20261204122035.GA3159023@e132581.arm.com>
References: <20261125-james-kvm-pin-pmu-test-v1-1-c3ce989233fb@linaro.org>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261125-james-kvm-pin-pmu-test-v1-1-c3ce989233fb@linaro.org>

On Wed, Nov 25, 2026 at 03:36:03PM +0000, James Clark wrote:
> The vpmu_counter_access test reads the maximum PMCR_EL0.N from one VM
> and then creates new VMs for each number of counters up to that limit.
> If the test migrates between CPU types the limit may not be valid for
> the new VM which causes:
> 
>   ==== Test Assertion Failure ====
>     arm64/vpmu_counter_access.c:483: !ret
>     pid=9165 tid=9165 errno=22 - Invalid argument
>   ...
>     KVM_SET_DEVICE_ATTR failed, rc: -1 errno: 22 (Invalid argument)
> 
> For example on a Radxa Orion O6 with 20 counters on the big cores and 6
> on the little cores, this happens on most runs.
> 
> Fix it by pinning the test to the CPU that it starts on before any VMs
> are created.

It seems pinning the test thread is sufficient here. The same thread
calls vcpu_run(), so the guest also runs on that CPU.

> Signed-off-by: James Clark <james.clark@linaro.org>

Reviewed-by: Leo Yan <leo.yan@arm.com>
