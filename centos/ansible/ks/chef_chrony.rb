package 'chrony' do
	action :install
end

service 'chronyd' do
	action:[:enable, :start] 
end


